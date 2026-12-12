import 'package:flutter/material.dart';

import '../../../../core/constants/admin_constants.dart';
import '../../../../core/constants/admin_strings.dart';
import '../../../../core/theme/admin_colors.dart';
import '../../../../core/theme/admin_text_styles.dart';
import '../../../categories/domain/entities/category.dart';

/// Category tabs above the product list, then the chosen one's filters —
/// each with how many products it holds.
class CategoryFilterBar extends StatelessWidget {
  final List<Category> categories;
  final Map<String, int> counts;
  final String? categoryId;
  final String? filterId;
  final ValueChanged<String?> onCategory;
  final ValueChanged<String?> onFilter;

  const CategoryFilterBar({
    super.key,
    required this.categories,
    required this.counts,
    required this.categoryId,
    required this.filterId,
    required this.onCategory,
    required this.onFilter,
  });

  @override
  Widget build(BuildContext context) {
    final filters = categories.where((c) => c.id == categoryId).firstOrNull?.filters ?? const <ProductFilter>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ChipRow(children: [
          _Chip(label: AdminStrings.all, selected: categoryId == null, onTap: () => onCategory(null)),
          for (final c in categories)
            _Chip(label: c.name, count: counts[c.id], selected: c.id == categoryId, onTap: () => onCategory(c.id)),
        ]),
        if (filters.isNotEmpty) ...[
          const SizedBox(height: AdminConstants.spacingSm),
          _ChipRow(children: [
            _Chip(label: AdminStrings.all, selected: filterId == null, small: true, onTap: () => onFilter(null)),
            for (final f in filters)
              _Chip(label: f.name, count: counts[f.id], selected: f.id == filterId, small: true, onTap: () => onFilter(f.id)),
          ]),
        ],
      ],
    );
  }
}

class _ChipRow extends StatelessWidget {
  final List<Widget> children;

  const _ChipRow({required this.children});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final c in children)
              Padding(padding: const EdgeInsetsDirectional.only(end: AdminConstants.spacingSm), child: c),
          ],
        ),
      );
}

class _Chip extends StatelessWidget {
  final String label;
  final int? count;
  final bool selected;
  final bool small;
  final VoidCallback onTap;

  const _Chip({required this.label, this.count, required this.selected, this.small = false, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(count == null ? label : '$label  $count'),
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onTap(),
      visualDensity: small ? VisualDensity.compact : null,
      backgroundColor: AdminColors.surface,
      selectedColor: AdminColors.gold.withValues(alpha: 0.18),
      side: BorderSide(color: selected ? AdminColors.gold : AdminColors.border),
      labelStyle: AdminTextStyles.caption.copyWith(color: selected ? AdminColors.gold : AdminColors.textSecondary),
    );
  }
}
