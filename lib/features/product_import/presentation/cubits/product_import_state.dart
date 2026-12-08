import 'package:equatable/equatable.dart';

import '../../../categories/domain/entities/category.dart';
import '../../domain/import_draft.dart';

enum ImportStep { pick, preview, importing, done }

class ProductImportState extends Equatable {
  final ImportStep step;
  final List<Category> categories;
  final Category? category;
  final String? filterId;
  final bool orderable;
  final String? source;
  final List<ImportDraft> drafts;
  final int progress;
  final List<ImportBatch> batches;

  /// Something running in the history list (publish, move, delete).
  final String? busyBatchId;

  /// Products the last run couldn't save, with why — shown after it.
  final List<String> failures;

  /// One-shot message for a snackbar.
  final String? notice;

  const ProductImportState({
    this.step = ImportStep.pick,
    this.categories = const [],
    this.category,
    this.filterId,
    this.orderable = true,
    this.source,
    this.drafts = const [],
    this.progress = 0,
    this.batches = const [],
    this.busyBatchId,
    this.failures = const [],
    this.notice,
  });

  /// Every category with filters must get one — products filed under a
  /// category alone wouldn't show in its filtered lists.
  bool get hasTarget => category != null && (category!.filters.isEmpty || filterId != null);

  int get flagged => drafts.where((d) => d.notes.isNotEmpty).length;

  String categoryName(String id) => categories.where((c) => c.id == id).firstOrNull?.name ?? id;

  String? filterName(String categoryId, String? filterId) => categories
      .where((c) => c.id == categoryId)
      .firstOrNull
      ?.filters
      .where((f) => f.id == filterId)
      .firstOrNull
      ?.name;

  ProductImportState copyWith({
    ImportStep? step,
    List<Category>? categories,
    Category? Function()? category,
    String? Function()? filterId,
    bool? orderable,
    String? source,
    List<ImportDraft>? drafts,
    int? progress,
    List<ImportBatch>? batches,
    String? Function()? busyBatchId,
    List<String>? failures,
    String? notice,
  }) =>
      ProductImportState(
        step: step ?? this.step,
        categories: categories ?? this.categories,
        category: category == null ? this.category : category(),
        filterId: filterId == null ? this.filterId : filterId(),
        orderable: orderable ?? this.orderable,
        source: source ?? this.source,
        drafts: drafts ?? this.drafts,
        progress: progress ?? this.progress,
        batches: batches ?? this.batches,
        busyBatchId: busyBatchId == null ? this.busyBatchId : busyBatchId(),
        failures: failures ?? this.failures,
        notice: notice,
      );

  @override
  List<Object?> get props =>
      [step, categories, category, filterId, orderable, source, drafts, progress, batches, busyBatchId, failures, notice];
}
