import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/data/admin_cache.dart';
import '../../../core/data/catalog_version.dart';
import '../../../core/media/image_encoder.dart';
import '../../../core/media/media_image.dart';
import '../../../core/media/media_service.dart';
import '../../products/data/repository/firebase_admin_products_repository.dart';
import '../../products/domain/entities/product.dart';
import '../../products/domain/entities/product_private.dart';
import '../domain/import_draft.dart';

/// Imports wait in `importDrafts` (admin-only, the app never reads it) until
/// published; every product, waiting or live, carries its `importBatch` so
/// a whole run can be moved, published or deleted at once.
class ProductImportRepository {
  final FirebaseFirestore _db;
  final MediaService _media;
  final FirebaseAdminProductsRepository _products;

  ProductImportRepository(this._db, this._media, this._products);

  static const String _drafts = 'importDrafts';
  static const String _batches = 'importBatches';

  /// Firestore caps a batch at 500 writes; publishing writes 3 per product.
  static const int _chunk = 150;

  CollectionReference<Map<String, dynamic>> get _batchRef => _db.collection(_batches);

  Future<List<ImportBatch>> getBatches() async {
    final snap = await _batchRef.orderBy('createdAt', descending: true).get();
    return [
      for (final d in snap.docs)
        ImportBatch(
          id: d.id,
          source: d.data()['source'] as String? ?? '',
          categoryId: d.data()['categoryId'] as String? ?? '',
          filterId: d.data()['filterId'] as String?,
          count: (d.data()['count'] as num?)?.toInt() ?? 0,
          published: d.data()['published'] as bool? ?? false,
          createdAt: (d.data()['createdAt'] as Timestamp?)?.toDate(),
        ),
    ];
  }

  /// Saves the drafts one by one (pictures first). Ones already saved by an
  /// earlier, interrupted run of the same file are skipped. One bad product
  /// (a broken picture…) doesn't stop the rest: it comes back with its
  /// error, and importing the same file again retries just those.
  Future<List<(ImportDraft, Object)>> stage(
    ImportBatch batch,
    List<ImportDraft> drafts, {
    required bool orderable,
    void Function(int done)? onProgress,
  }) async {
    await _batchRef.doc(batch.id).set({
      'source': batch.source,
      'categoryId': batch.categoryId,
      'filterId': batch.filterId,
      'count': drafts.length,
      'published': false,
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    final saved = {for (final d in (await _inBatch(_drafts, batch.id)).docs) d.id};
    final failed = <(ImportDraft, Object)>[];
    for (final (i, draft) in drafts.indexed) {
      final id = 'I-${draft.key}';
      if (!saved.contains(id)) {
        try {
          await _stageOne(id, batch, draft, orderable);
        } catch (e) {
          failed.add((draft, e));
        }
      }
      onProgress?.call(i + 1);
    }
    return failed;
  }

  Future<void> _stageOne(String id, ImportBatch batch, ImportDraft d, bool orderable) async {
    final product = Product(
      id: id,
      name: d.name,
      category: batch.categoryId,
      filterId: batch.filterId,
      price: d.price,
      description: d.description,
      ingredients: d.ingredients,
      benefits: d.benefits,
      usage: d.usage,
      warnings: d.warnings,
      isOrderable: orderable,
      sizes: {...d.sizes},
      sizePrices: d.sizePrices,
      colorIds: d.colorIds,
    );
    final images = await _media.save('products/$id', [for (final b in d.images) PickedImage(b)], ImageSpec.product);
    await _db.collection(_drafts).doc(id).set({
      ...await _products.toMap(product),
      'imageUrls': images,
      'importBatch': batch.id,
      'private': _products.privateToMap(ProductPrivate(costPrice: d.costPrice, sourceUrl: d.sourceUrl)),
    });
  }

  /// The waiting products go live, newest-first order kept by createdAt.
  Future<void> publish(String batchId) async {
    AdminCache.clear();
    final docs = (await _inBatch(_drafts, batchId)).docs;
    for (var i = 0; i < docs.length; i += _chunk) {
      final batch = _db.batch();
      for (final d in docs.skip(i).take(_chunk)) {
        final data = {...d.data()};
        final private = Map<String, dynamic>.from(data.remove('private') as Map? ?? const {});
        batch
          ..set(_db.collection('products').doc(d.id), {...data, 'createdAt': FieldValue.serverTimestamp()})
          ..set(_db.collection('productsPrivate').doc(d.id), private)
          ..delete(d.reference);
      }
      CatalogVersion.bump(_db, batch);
      await batch.commit();
    }
    await _batchRef.doc(batchId).update({'published': true});
  }

  /// Files the whole run under another category/filter, live or waiting.
  Future<void> move(String batchId, String categoryId, String? filterId) async {
    AdminCache.clear();
    final fields = {'categoryId': categoryId, 'filterId': filterId, ...await _products.categoryFields(categoryId)};
    for (final collection in const [_drafts, 'products']) {
      final docs = (await _inBatch(collection, batchId)).docs;
      for (var i = 0; i < docs.length; i += 450) {
        final batch = _db.batch();
        for (final d in docs.skip(i).take(450)) {
          batch.update(d.reference, fields);
        }
        CatalogVersion.bump(_db, batch);
        await batch.commit();
      }
    }
    await _batchRef.doc(batchId).update({'categoryId': categoryId, 'filterId': filterId});
  }

  /// Deletes every product of the run (live or waiting) and its pictures.
  Future<void> delete(String batchId) async {
    AdminCache.clear();
    final images = <String>[];
    for (final collection in const [_drafts, 'products']) {
      final docs = (await _inBatch(collection, batchId)).docs;
      for (var i = 0; i < docs.length; i += 200) {
        final batch = _db.batch();
        for (final d in docs.skip(i).take(200)) {
          images.addAll([...?(d.data()['imageUrls'] as List?)?.cast<String>()]);
          batch
            ..delete(d.reference)
            ..delete(_db.collection('productsPrivate').doc(d.id));
        }
        CatalogVersion.bump(_db, batch);
        await batch.commit();
      }
    }
    await _batchRef.doc(batchId).delete();
    await _media.removeUnused(images);
  }

  Future<QuerySnapshot<Map<String, dynamic>>> _inBatch(String collection, String batchId) =>
      _db.collection(collection).where('importBatch', isEqualTo: batchId).get();
}
