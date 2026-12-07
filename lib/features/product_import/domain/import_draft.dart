import 'dart:typed_data';

import 'package:equatable/equatable.dart';

/// One product read from an import file, before it's saved. Several lines
/// of the file sharing a groupId (6 pieces / 12 pieces, white / black)
/// become one draft with options.
class ImportDraft extends Equatable {
  /// Stable across re-runs of the same file, so an interrupted import
  /// continues instead of duplicating.
  final String key;
  final String name;

  /// The cheapest option — what cards show.
  final double price;
  final double? costPrice;
  final String? sourceUrl;
  final List<String> sizes;
  final Map<String, double> sizePrices;
  final Set<String> colorIds;
  final List<Uint8List> images;
  final String description;
  final String? benefits;
  final String? usage;
  final String? ingredients;
  final String? warnings;

  /// What to check before importing (from the file, plus what the parser
  /// noticed: no images, an unknown colour…).
  final List<String> notes;

  const ImportDraft({
    required this.key,
    required this.name,
    required this.price,
    this.costPrice,
    this.sourceUrl,
    this.sizes = const [],
    this.sizePrices = const {},
    this.colorIds = const {},
    this.images = const [],
    this.description = '',
    this.benefits,
    this.usage,
    this.ingredients,
    this.warnings,
    this.notes = const [],
  });

  ImportDraft rename(String name) => ImportDraft(
        key: key,
        name: name,
        price: price,
        costPrice: costPrice,
        sourceUrl: sourceUrl,
        sizes: sizes,
        sizePrices: sizePrices,
        colorIds: colorIds,
        images: images,
        description: description,
        benefits: benefits,
        usage: usage,
        ingredients: ingredients,
        warnings: warnings,
        notes: notes,
      );

  @override
  List<Object?> get props => [key, name, price, sizes, sizePrices, colorIds, images.length, notes];
}

/// One run of the importer: where its products go and whether the app
/// shows them yet.
class ImportBatch extends Equatable {
  final String id;
  final String source;
  final String categoryId;
  final String? filterId;
  final int count;
  final bool published;
  final DateTime? createdAt;

  const ImportBatch({
    required this.id,
    required this.source,
    required this.categoryId,
    this.filterId,
    required this.count,
    this.published = false,
    this.createdAt,
  });

  /// The same file into the same place gets the same id, so running it
  /// again continues the earlier run instead of starting a second one.
  static String idFor(String source, String categoryId, String? filterId) {
    var hash = 0x811c9dc5;
    for (final unit in '$source|$categoryId|${filterId ?? ''}'.codeUnits) {
      hash = ((hash ^ unit) * 0x01000193) & 0xFFFFFFFF;
    }
    return 'B${hash.toRadixString(36)}';
  }

  @override
  List<Object?> get props => [id, source, categoryId, filterId, count, published, createdAt];
}
