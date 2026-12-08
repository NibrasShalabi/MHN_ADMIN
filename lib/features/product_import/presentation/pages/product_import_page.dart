import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../../../core/constants/admin_constants.dart';
import '../../../../core/constants/admin_strings.dart';
import '../../../../core/theme/admin_colors.dart';
import '../../../../core/theme/admin_text_styles.dart';
import '../../../../core/widgets/admin_button.dart';
import '../../../../core/widgets/admin_card.dart';
import '../../../../core/widgets/admin_confirm_dialog.dart';
import '../../../categories/data/repository/categories_repository.dart';
import '../../../presets/data/repository/presets_repository.dart';
import '../../data/product_import_repository.dart';
import '../../domain/import_draft.dart';
import '../cubits/product_import_cubit.dart';
import '../cubits/product_import_state.dart';
import '../widgets/category_target_picker.dart';
import '../widgets/import_batch_tile.dart';
import '../widgets/import_dialogs.dart';
import '../widgets/import_preview_tile.dart';

/// ZIP in → preview → saved as waiting drafts → reviewed → published.
/// Nothing reaches the app before "publish" (docs/product_import.md).
class ProductImportPage extends StatelessWidget {
  const ProductImportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final getIt = GetIt.instance;
    return BlocProvider(
      create: (_) => ProductImportCubit(
        getIt<ProductImportRepository>(),
        getIt<CategoriesRepository>(),
        getIt<PresetsRepository>(),
      )..load(),
      child: BlocListener<ProductImportCubit, ProductImportState>(
        listenWhen: (_, s) => s.notice != null,
        listener: (context, s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.notice!))),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [_NewImport(), SizedBox(height: AdminConstants.spacingLg), _History()],
        ),
      ),
    );
  }
}

class _NewImport extends StatelessWidget {
  const _NewImport();

  Future<void> _pickFile(ProductImportCubit cubit) async {
    final file = await openFile(acceptedTypeGroups: const [XTypeGroup(label: 'zip', extensions: ['zip'])]);
    if (file != null) await cubit.openFile(file.name, await file.readAsBytes());
  }

  Future<void> _confirmImport(BuildContext context, ProductImportState s) async {
    final where = [s.category!.name, ?s.filterName(s.category!.id, s.filterId)].join(' ← ');
    final ok = await showAdminConfirm(context,
        title: AdminStrings.importConfirm(s.drafts.length, where), message: AdminStrings.importConfirmHint);
    if (ok && context.mounted) await context.read<ProductImportCubit>().runImport();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductImportCubit, ProductImportState>(
      buildWhen: (a, b) => a.step != b.step || a.drafts != b.drafts || a.progress != b.progress ||
          a.category != b.category || a.filterId != b.filterId || a.orderable != b.orderable ||
          a.categories != b.categories || a.failures != b.failures,
      builder: (context, s) {
        final cubit = context.read<ProductImportCubit>();
        return AdminCard(
          title: AdminStrings.importNew,
          child: switch (s.step) {
            ImportStep.pick => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CategoryTargetPicker(
                    categories: s.categories,
                    category: s.category,
                    filterId: s.filterId,
                    onCategory: cubit.selectCategory,
                    onFilter: cubit.selectFilter,
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: s.orderable,
                    activeThumbColor: AdminColors.gold,
                    onChanged: cubit.setOrderable,
                    title: Text(AdminStrings.productOrderable, style: AdminTextStyles.label),
                    subtitle: Text(AdminStrings.productOrderableHint, style: AdminTextStyles.caption),
                  ),
                  const SizedBox(height: AdminConstants.spacingSm),
                  AdminButton(
                    label: AdminStrings.importPickZip,
                    icon: Icons.folder_zip_outlined,
                    onPressed: s.hasTarget ? () => _pickFile(cubit) : null,
                  ),
                ],
              ),
            ImportStep.preview => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(AdminStrings.importSummary(s.source ?? '', s.drafts.length, s.flagged), style: AdminTextStyles.body),
                  const SizedBox(height: AdminConstants.spacingMd),
                  for (final (i, d) in s.drafts.indexed)
                    ImportPreviewTile(
                      key: ValueKey(d.key),
                      draft: d,
                      onRename: (name) => cubit.rename(i, name),
                      onSkip: () => cubit.skip(i),
                    ),
                  const SizedBox(height: AdminConstants.spacingMd),
                  Row(
                    children: [
                      Expanded(
                        child: AdminButton(
                          label: AdminStrings.importRun(s.drafts.length),
                          icon: Icons.cloud_upload_outlined,
                          onPressed: s.drafts.isEmpty ? null : () => _confirmImport(context, s),
                        ),
                      ),
                      const SizedBox(width: AdminConstants.spacingSm),
                      AdminButton(label: AdminStrings.cancel, kind: AdminButtonKind.secondary, onPressed: cubit.reset),
                    ],
                  ),
                ],
              ),
            ImportStep.importing => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LinearProgressIndicator(value: s.drafts.isEmpty ? null : s.progress / s.drafts.length, color: AdminColors.gold),
                  const SizedBox(height: AdminConstants.spacingSm),
                  Text(AdminStrings.importProgress(s.progress, s.drafts.length), style: AdminTextStyles.caption),
                ],
              ),
            ImportStep.done => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(AdminStrings.importDone(s.drafts.length - s.failures.length), style: AdminTextStyles.body),
                  if (s.failures.isNotEmpty) ...[
                    const SizedBox(height: AdminConstants.spacingMd),
                    Text(AdminStrings.importFailed(s.failures.length),
                        style: AdminTextStyles.body.copyWith(color: AdminColors.danger)),
                    for (final f in s.failures)
                      SelectableText('• $f', style: AdminTextStyles.caption.copyWith(color: AdminColors.warning)),
                    const SizedBox(height: AdminConstants.spacingSm),
                    AdminButton(
                      label: AdminStrings.importRetry,
                      icon: Icons.refresh,
                      onPressed: () => _confirmImport(context, s),
                    ),
                  ],
                  const SizedBox(height: AdminConstants.spacingMd),
                  AdminButton(label: AdminStrings.importAnother, kind: AdminButtonKind.secondary, onPressed: cubit.reset),
                ],
              ),
          },
        );
      },
    );
  }
}

class _History extends StatelessWidget {
  const _History();

  Future<void> _publish(BuildContext context, ImportBatch b) async {
    final ok = await showAdminConfirm(context, title: AdminStrings.importPublishConfirm(b.count));
    if (ok && context.mounted) await context.read<ProductImportCubit>().publish(b.id);
  }

  Future<void> _move(BuildContext context, ProductImportState s, ImportBatch b) async {
    final target = await showMoveImportDialog(context, s.categories);
    if (target != null && context.mounted) await context.read<ProductImportCubit>().move(b.id, target.$1, target.$2);
  }

  Future<void> _delete(BuildContext context, ImportBatch b) async {
    if (await showDeleteImportDialog(context, b.count) && context.mounted) {
      await context.read<ProductImportCubit>().delete(b.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductImportCubit, ProductImportState>(
      buildWhen: (a, b) => a.batches != b.batches || a.busyBatchId != b.busyBatchId || a.categories != b.categories,
      builder: (context, s) => AdminCard(
        title: AdminStrings.importHistory,
        child: s.batches.isEmpty
            ? Text(AdminStrings.noData, style: AdminTextStyles.caption)
            : Column(
                children: [
                  for (final b in s.batches)
                    ImportBatchTile(
                      batch: b,
                      target: [s.categoryName(b.categoryId), ?s.filterName(b.categoryId, b.filterId)].join(' ← '),
                      busy: s.busyBatchId == b.id,
                      onPublish: () => _publish(context, b),
                      onMove: () => _move(context, s, b),
                      onDelete: () => _delete(context, b),
                    ),
                ],
              ),
      ),
    );
  }
}
