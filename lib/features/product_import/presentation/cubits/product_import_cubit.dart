import 'dart:typed_data';

import '../../../../core/bloc/safe_cubit.dart';
import '../../../../core/error/admin_error.dart';
import '../../../categories/data/repository/categories_repository.dart';
import '../../../categories/domain/entities/category.dart';
import '../../../presets/data/repository/presets_repository.dart';
import '../../data/product_import_repository.dart';
import '../../domain/import_draft.dart';
import '../../domain/import_parser.dart';
import 'product_import_state.dart';

class ProductImportCubit extends SafeCubit<ProductImportState> {
  final ProductImportRepository _repository;
  final CategoriesRepository _categories;
  final PresetsRepository _presets;

  ProductImportCubit(this._repository, this._categories, this._presets) : super(const ProductImportState());

  Future<void> load() => _try(() async {
        final categories = await _categories.getCategories();
        emit(state.copyWith(
          categories: [for (final c in categories) if (c.scope != CategoryScope.loyalty) c],
          batches: await _repository.getBatches(),
        ));
      });

  /// Fitness products (supplements, medicines) start as consult-only.
  void selectCategory(Category? c) => emit(state.copyWith(
        category: () => c,
        filterId: () => null,
        orderable: c?.scope != CategoryScope.fitness,
      ));

  void selectFilter(String? id) => emit(state.copyWith(filterId: () => id));

  void setOrderable(bool v) => emit(state.copyWith(orderable: v));

  /// The target is part of the batch id, so it's fixed once a file is read.
  Future<void> openFile(String name, Uint8List bytes) => _try(() async {
        final colors = {for (final c in (await _presets.getPresets()).colors) c.name: c.id};
        final drafts = ImportParser.parse(
          bytes,
          batchId: ImportBatch.idFor(name, state.category!.id, state.filterId),
          colorIds: colors,
        );
        emit(state.copyWith(step: ImportStep.preview, source: name, drafts: drafts, progress: 0));
      });

  void rename(int index, String name) =>
      emit(state.copyWith(drafts: [...state.drafts]..[index] = state.drafts[index].rename(name.trim())));

  void skip(int index) => emit(state.copyWith(drafts: [...state.drafts]..removeAt(index)));

  void reset() => emit(state.copyWith(step: ImportStep.pick, drafts: const [], progress: 0, failures: const []));

  Future<void> runImport() async {
    final batch = ImportBatch(
      id: ImportBatch.idFor(state.source!, state.category!.id, state.filterId),
      source: state.source!,
      categoryId: state.category!.id,
      filterId: state.filterId,
      count: state.drafts.length,
    );
    emit(state.copyWith(step: ImportStep.importing, progress: 0, failures: const []));
    try {
      final failed = await _repository.stage(batch, state.drafts,
          orderable: state.orderable, onProgress: (done) => emit(state.copyWith(progress: done)));
      emit(state.copyWith(
        step: ImportStep.done,
        batches: await _repository.getBatches(),
        failures: [for (final (d, e) in failed) '${d.name}: ${_reason(e)}'],
      ));
    } catch (e) {
      // What was saved stays; importing the same file again continues.
      emit(state.copyWith(step: ImportStep.preview, notice: AdminError.message(e)));
    }
  }

  /// The raw cause, short — "something went wrong" can't be fixed.
  static String _reason(Object e) {
    final raw = '$e'.replaceFirst('Exception: ', '');
    return raw.length > 160 ? '${raw.substring(0, 160)}…' : raw;
  }

  Future<void> publish(String batchId) => _onBatch(batchId, () => _repository.publish(batchId));

  Future<void> move(String batchId, String categoryId, String? filterId) =>
      _onBatch(batchId, () => _repository.move(batchId, categoryId, filterId));

  Future<void> delete(String batchId) => _onBatch(batchId, () => _repository.delete(batchId));

  Future<void> _onBatch(String batchId, Future<void> Function() action) async {
    emit(state.copyWith(busyBatchId: () => batchId));
    await _try(() async {
      await action();
      emit(state.copyWith(batches: await _repository.getBatches()));
    });
    emit(state.copyWith(busyBatchId: () => null));
  }

  Future<void> _try(Future<void> Function() body) async {
    try {
      await body();
    } catch (e) {
      emit(state.copyWith(notice: AdminError.message(e)));
    }
  }
}
