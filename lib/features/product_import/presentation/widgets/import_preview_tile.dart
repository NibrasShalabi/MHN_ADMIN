import 'package:flutter/material.dart';

import '../../../../core/constants/admin_constants.dart';
import '../../../../core/constants/admin_strings.dart';
import '../../../../core/media/media_image.dart';
import '../../../../core/media/media_thumb.dart';
import '../../../../core/theme/admin_colors.dart';
import '../../../../core/theme/admin_text_styles.dart';
import '../../domain/import_draft.dart';

/// One product before import: its picture, an editable name, the price,
/// options and anything to check. Flagged ones are outlined.
class ImportPreviewTile extends StatelessWidget {
  final ImportDraft draft;
  final ValueChanged<String> onRename;
  final VoidCallback onSkip;

  const ImportPreviewTile({super.key, required this.draft, required this.onRename, required this.onSkip});

  @override
  Widget build(BuildContext context) {
    final flagged = draft.notes.isNotEmpty;
    final options = [
      for (final s in draft.sizes) '$s · \$${(draft.sizePrices[s] ?? draft.price).toStringAsFixed(2)}',
      if (draft.colorIds.isNotEmpty) AdminStrings.importColors(draft.colorIds.length),
    ];
    return Container(
      margin: const EdgeInsets.only(bottom: AdminConstants.spacingSm),
      padding: const EdgeInsets.all(AdminConstants.spacingSm),
      decoration: BoxDecoration(
        color: AdminColors.canvas,
        borderRadius: BorderRadius.circular(AdminConstants.radiusSm),
        border: Border.all(color: flagged ? AdminColors.warning : AdminColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MediaThumb(image: draft.images.isEmpty ? null : PickedImage(draft.images.first), width: 64),
          const SizedBox(width: AdminConstants.spacingMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  initialValue: draft.name,
                  style: AdminTextStyles.body,
                  decoration: const InputDecoration(isDense: true, border: InputBorder.none),
                  onChanged: onRename,
                ),
                Text(
                  [
                    '\$${draft.price.toStringAsFixed(2)}',
                    AdminStrings.importImages(draft.images.length),
                    ...options,
                  ].join('   ·   '),
                  style: AdminTextStyles.caption,
                ),
                for (final note in draft.notes)
                  Text('⚠ $note', style: AdminTextStyles.caption.copyWith(color: AdminColors.warning)),
              ],
            ),
          ),
          IconButton(
            tooltip: AdminStrings.importSkip,
            icon: const Icon(Icons.close, size: 18, color: AdminColors.danger),
            onPressed: onSkip,
          ),
        ],
      ),
    );
  }
}
