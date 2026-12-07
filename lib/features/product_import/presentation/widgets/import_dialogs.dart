import 'package:flutter/material.dart';

import '../../../../core/constants/admin_strings.dart';
import '../../../../core/theme/admin_colors.dart';
import '../../../../core/theme/admin_text_styles.dart';
import '../../../../core/widgets/admin_text_input.dart';
import '../../../categories/domain/entities/category.dart';
import 'category_target_picker.dart';

/// Where to move a whole import. Resolves to (category, filter) or null.
Future<(String, String?)?> showMoveImportDialog(BuildContext context, List<Category> categories) =>
    showDialog<(String, String?)>(context: context, builder: (_) => _MoveDialog(categories: categories));

/// Deleting a whole import needs its product count typed — a slip can't
/// wipe a thousand products.
Future<bool> showDeleteImportDialog(BuildContext context, int count) async =>
    await showDialog<bool>(context: context, builder: (_) => _DeleteDialog(count: count)) ?? false;

class _MoveDialog extends StatefulWidget {
  final List<Category> categories;

  const _MoveDialog({required this.categories});

  @override
  State<_MoveDialog> createState() => _MoveDialogState();
}

class _MoveDialogState extends State<_MoveDialog> {
  Category? _category;
  String? _filterId;

  bool get _ready => _category != null && (_category!.filters.isEmpty || _filterId != null);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AdminColors.surface,
      title: Text(AdminStrings.importMove, style: AdminTextStyles.sectionTitle),
      content: SizedBox(
        width: 420,
        child: CategoryTargetPicker(
          categories: widget.categories,
          category: _category,
          filterId: _filterId,
          onCategory: (c) => setState(() {
            _category = c;
            _filterId = null;
          }),
          onFilter: (f) => setState(() => _filterId = f),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text(AdminStrings.cancel)),
        TextButton(
          onPressed: _ready ? () => Navigator.pop(context, (_category!.id, _filterId)) : null,
          child: const Text(AdminStrings.confirm),
        ),
      ],
    );
  }
}

class _DeleteDialog extends StatefulWidget {
  final int count;

  const _DeleteDialog({required this.count});

  @override
  State<_DeleteDialog> createState() => _DeleteDialogState();
}

class _DeleteDialogState extends State<_DeleteDialog> {
  final _typed = TextEditingController();

  @override
  void dispose() {
    _typed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AdminColors.surface,
      title: Text(AdminStrings.importDeleteTitle(widget.count), style: AdminTextStyles.sectionTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AdminStrings.importDeleteHint(widget.count), style: AdminTextStyles.caption),
          const SizedBox(height: 12),
          AdminTextInput(controller: _typed, keyboardType: TextInputType.number, onChanged: (_) => setState(() {})),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text(AdminStrings.cancel)),
        TextButton(
          onPressed: _typed.text.trim() == '${widget.count}' ? () => Navigator.pop(context, true) : null,
          child: Text(AdminStrings.delete, style: const TextStyle(color: AdminColors.danger)),
        ),
      ],
    );
  }
}
