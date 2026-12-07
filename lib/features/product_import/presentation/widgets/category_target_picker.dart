import 'package:flutter/material.dart';

import '../../../../core/constants/admin_constants.dart';
import '../../../../core/constants/admin_strings.dart';
import '../../../../core/widgets/admin_dropdown.dart';
import '../../../../core/widgets/admin_field.dart';
import '../../../categories/domain/entities/category.dart';

/// Category, then one of its filters — where an import's products go.
class CategoryTargetPicker extends StatelessWidget {
  final List<Category> categories;
  final Category? category;
  final String? filterId;
  final ValueChanged<Category?> onCategory;
  final ValueChanged<String?> onFilter;

  const CategoryTargetPicker({
    super.key,
    required this.categories,
    required this.category,
    required this.filterId,
    required this.onCategory,
    required this.onFilter,
  });

  @override
  Widget build(BuildContext context) {
    final filters = category?.filters ?? const <ProductFilter>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminField(
          label: AdminStrings.productCategory,
          isRequired: true,
          child: AdminDropdown<Category>(
            value: category,
            items: categories,
            labelOf: (c) => '${c.name} · ${c.scope.label}',
            hint: AdminStrings.selectCategory,
            onChanged: onCategory,
          ),
        ),
        if (filters.isNotEmpty) ...[
          const SizedBox(height: AdminConstants.spacingSm),
          AdminField(
            label: AdminStrings.productFilter,
            isRequired: true,
            child: AdminDropdown<ProductFilter>(
              value: filters.where((f) => f.id == filterId).firstOrNull,
              items: filters,
              labelOf: (f) => f.name,
              hint: AdminStrings.selectFilter,
              onChanged: (f) => onFilter(f?.id),
            ),
          ),
        ],
      ],
    );
  }
}
