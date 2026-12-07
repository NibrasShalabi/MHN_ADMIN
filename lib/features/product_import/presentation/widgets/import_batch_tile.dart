import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/admin_constants.dart';
import '../../../../core/constants/admin_strings.dart';
import '../../../../core/theme/admin_colors.dart';
import '../../../../core/theme/admin_text_styles.dart';
import '../../../../core/widgets/admin_status_chip.dart';
import '../../domain/import_draft.dart';

/// One import run in the history: where it went, how many, and what can
/// still be done with it.
class ImportBatchTile extends StatelessWidget {
  final ImportBatch batch;
  final String target;
  final bool busy;
  final VoidCallback onPublish;
  final VoidCallback onMove;
  final VoidCallback onDelete;

  const ImportBatchTile({
    super.key,
    required this.batch,
    required this.target,
    required this.busy,
    required this.onPublish,
    required this.onMove,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AdminConstants.spacingSm),
      padding: const EdgeInsets.all(AdminConstants.spacingMd),
      decoration: BoxDecoration(
        color: AdminColors.canvas,
        borderRadius: BorderRadius.circular(AdminConstants.radiusSm),
        border: Border.all(color: AdminColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(batch.source, style: AdminTextStyles.body),
                Text(
                  [
                    target,
                    AdminStrings.importCount(batch.count),
                    if (batch.createdAt case final d?) DateFormat('yyyy/MM/dd HH:mm').format(d),
                  ].join('   ·   '),
                  style: AdminTextStyles.caption,
                ),
              ],
            ),
          ),
          AdminStatusChip(
            label: batch.published ? AdminStrings.importPublished : AdminStrings.importWaiting,
            color: batch.published ? AdminColors.success : AdminColors.warning,
          ),
          const SizedBox(width: AdminConstants.spacingSm),
          if (busy)
            const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
          else ...[
            if (!batch.published)
              IconButton(
                tooltip: AdminStrings.importPublish,
                icon: const Icon(Icons.publish_outlined, color: AdminColors.success),
                onPressed: onPublish,
              ),
            IconButton(
              tooltip: AdminStrings.importMove,
              icon: const Icon(Icons.drive_file_move_outline, color: AdminColors.gold),
              onPressed: onMove,
            ),
            IconButton(
              tooltip: AdminStrings.delete,
              icon: const Icon(Icons.delete_outline, color: AdminColors.danger),
              onPressed: onDelete,
            ),
          ],
        ],
      ),
    );
  }
}
