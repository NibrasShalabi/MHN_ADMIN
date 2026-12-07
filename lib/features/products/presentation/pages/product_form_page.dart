import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/admin_constants.dart';
import '../../../../core/constants/admin_strings.dart';
import '../../../../core/theme/admin_colors.dart';
import '../../../../core/theme/admin_text_styles.dart';
import '../../../../core/widgets/admin_button.dart';
import '../../../../core/widgets/admin_card.dart';
import '../../../../core/widgets/admin_dropdown.dart';
import '../../../../core/widgets/admin_field.dart';
import '../../../../core/media/media_image.dart';
import '../../../../core/widgets/admin_image_picker.dart';
import '../../../../core/widgets/admin_text_input.dart';
import '../../../categories/data/repository/categories_repository.dart';
import '../../../categories/domain/entities/category.dart';
import '../../../presets/data/repository/presets_repository.dart';
import '../../../presets/domain/entities/presets.dart';
import '../../../presets/presentation/widgets/product_variants_section.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/product_private.dart';
import '../cubits/products_cubit.dart';

class ProductFormPage extends StatefulWidget {
  final Product? product;
  /// Opened from the loyalty gifts tab → always points.
  final ProductPricing pricingMode;

  /// Opened from Fire deals → New product: no category or discount, and the
  /// page pops with the saved product so the deal can use it.
  final bool dealOnly;

  /// Opened from the fitness section: only its categories are offered, and
  /// new products start as consult-only (shown, not orderable).
  final CategoryScope? scope;

  /// Opened from a supplier's page: only that supplier's categories.
  final String? supplierId;

  const ProductFormPage({
    super.key,
    this.product,
    this.pricingMode = ProductPricing.money,
    this.dealOnly = false,
    this.scope,
    this.supplierId,
  });

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  /// The shop's own size sets, colours and size charts (defaults until
  /// the admin saves some) — what the presets screen manages.
  final Future<CatalogPresets> _presetsFuture = GetIt.instance<PresetsRepository>().getPresets();

  late final TextEditingController _nameController;
  late final TextEditingController _priceController;
  late final TextEditingController _costPriceController;
  late final TextEditingController _shippingPriceController;
  late final TextEditingController _stockController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _ingredientsController;
  late final TextEditingController _benefitsController;
  late final TextEditingController _usageController;
  late final TextEditingController _warningsController;

  /// One per offered size, made on first show — empty = the main price.
  final Map<String, TextEditingController> _sizePriceControllers = {};
  late final TextEditingController _discountController;
  late final TextEditingController _sourceUrlController;

  late List<MediaImage> _images;
  late bool _isNew;
  late bool _isOrderable;
  SizeSet? _sizeSet;
  late Set<String> _sizes;
  late Set<String> _colorIds;
  SizeGuideTemplate? _sizeGuide;
  String? _categoryId;
  String? _filterId;

  /// Save stays disabled until the admin-only data is loaded — saving
  /// earlier would overwrite the stored cost/link with empty values.
  late bool _privateLoaded;
  late Future<List<Category>> _categoriesFuture;

  bool get _isEditing => widget.product != null;

  /// Opened from Loyalty → Gifts: priced in points, no category or discount.
  bool get _isGift => widget.pricingMode == ProductPricing.points;

  /// Category, sub-section and discount belong to regular store products only.
  bool get _hasCatalogFields => !_isGift && !_isDealOnly;
  bool get _isDealOnly => widget.dealOnly || (widget.product?.dealOnly ?? false);

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _nameController = TextEditingController(text: p?.name ?? '');
    _priceController = TextEditingController(
      text: p == null ? '' : _plain(p.price),
    );
    _costPriceController = TextEditingController();
    _sourceUrlController = TextEditingController();
    _shippingPriceController = TextEditingController(
      text: p?.shippingPrice == null ? '' : _plain(p!.shippingPrice!),
    );
    _stockController = TextEditingController(
      text: p?.stock?.toString() ?? '',
    );
    _descriptionController = TextEditingController(text: p?.description ?? '');
    _ingredientsController = TextEditingController(text: p?.ingredients ?? '');
    _benefitsController = TextEditingController(text: p?.benefits ?? '');
    _usageController = TextEditingController(text: p?.usage ?? '');
    _warningsController = TextEditingController(text: p?.warnings ?? '');
    _discountController = TextEditingController(
      text: p?.discountPercentage == null ? '' : p!.discountPercentage!.toStringAsFixed(0),
    );
    _images = [...?p?.images];
    _isNew = p?.isNew ?? false;
    _isOrderable = p?.isOrderable ?? widget.scope != CategoryScope.fitness;
    _sizeSet = p?.sizeSet;
    _sizes = {...?p?.sizes};
    _colorIds = {...?p?.colorIds};
    _sizeGuide = p?.sizeGuide;
    _categoryId = p?.category;
    _filterId = p?.filterId;
    _privateLoaded = p == null;
    if (p != null) _loadPrivate(p.id);
    _categoriesFuture = GetIt.instance<CategoriesRepository>().getCategories();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _costPriceController.dispose();
    _shippingPriceController.dispose();
    _stockController.dispose();
    _descriptionController.dispose();
    _ingredientsController.dispose();
    _benefitsController.dispose();
    _usageController.dispose();
    _warningsController.dispose();
    for (final c in _sizePriceControllers.values) {
      c.dispose();
    }
    _discountController.dispose();
    _sourceUrlController.dispose();
    super.dispose();
  }

  /// On failure save stays disabled — better than wiping the stored data.
  Future<void> _loadPrivate(String productId) async {
    final ProductPrivate private;
    try {
      private = await context.read<ProductsCubit>().loadPrivate(productId);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text(AdminStrings.somethingWentWrong)));
      }
      return;
    }
    if (!mounted) return;
    setState(() {
      _costPriceController.text = private.costPrice == null ? '' : _plain(private.costPrice!);
      _sourceUrlController.text = private.sourceUrl ?? '';
      _privateLoaded = true;
    });
  }

  /// ترقيم تلقائي عند الكتابة — كل سطر بيصير رقم. سطر
  void _applyNumbering(TextEditingController controller) {
    final text = controller.text;
    final lines = text.split('\n');
    final result = <String>[];
    int counter = 1;
    for (final line in lines) {
      final stripped = line.replaceAll(RegExp(r'^\d+\.\s*'), '').trim();
      if (stripped.isEmpty) {
        result.add('');
      } else {
        result.add('$counter. $stripped');
        counter++;
      }
    }
    final formatted = result.join('\n');
    if (formatted != text) {
      controller.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  Future<void> _openSourceUrl() async {
    final uri = Uri.tryParse(_sourceUrlController.text.trim());
    if (uri == null || !uri.hasScheme) return;
    await launchUrl(uri, webOnlyWindowName: '_blank');
  }

  /// Re-derived on every save, so re-saving an older loyalty product fixes it.
  Future<ProductPricing> _pricingForCategory() async {
    if (_isGift) return ProductPricing.points;
    final categories = await _categoriesFuture;
    final scope = categories.where((c) => c.id == _categoryId).firstOrNull?.scope;
    return scope == CategoryScope.loyalty ? ProductPricing.points : ProductPricing.money;
  }

  /// The saved product only knows its set's id (or, if older, just its
  /// sizes) — find the full preset so its chips show.
  SizeSet? _matchSizeSet(CatalogPresets presets) {
    final current = _sizeSet;
    if (current != null) return presets.sizeSets.where((s) => s.id == current.id).firstOrNull ?? current;
    if (_sizes.isEmpty) return null;
    return presets.sizeSets.where((s) => _sizes.every(s.sizes.contains)).firstOrNull;
  }

  /// The categories this form may file the product under.
  bool _offers(Category c) => switch ((widget.supplierId, widget.scope)) {
        (final id?, _) => c.supplierId == id,
        (null, final scope?) => c.scope == scope,
        _ => c.scope == CategoryScope.store,
      };

  /// 12 → "12", 9.5 → "9.5" — prices are dollars, cents must survive an edit.
  static String _plain(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : '$v';

  TextEditingController _sizePrice(String size) => _sizePriceControllers.putIfAbsent(size, () {
        final price = widget.product?.sizePrices[size];
        return TextEditingController(text: price == null ? '' : _plain(price));
      });

  static String? _text(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save() async {
    final price = double.tryParse(_priceController.text.trim()) ?? 0;
    final costPrice = double.tryParse(_costPriceController.text.trim());
    final shippingPrice = double.tryParse(_shippingPriceController.text.trim());
    // Empty = not counted (no limit); a number = tracked stock.
    final stock = int.tryParse(_stockController.text.trim());
    final discountPercentage = _hasCatalogFields ? double.tryParse(_discountController.text.trim()) : null;
    final pricing = await _pricingForCategory();
    if (!mounted) return;

    final product = Product(
      id: widget.product?.id ?? 'P-${DateTime.now().millisecondsSinceEpoch}',
      name: _nameController.text.trim(),
      category: _hasCatalogFields ? _categoryId : null,
      filterId: _hasCatalogFields ? _filterId : null,
      pricing: pricing,
      price: price,
      shippingPrice: shippingPrice,
      stock: stock,
      description: _descriptionController.text.trim(),
      ingredients: _ingredientsController.text.trim().isEmpty
          ? null
          : _ingredientsController.text.trim(),
      benefits: _benefitsController.text.trim().isEmpty
          ? null
          : _benefitsController.text.trim(),
      usage: _usageController.text.trim().isEmpty
          ? null
          : _usageController.text.trim(),
      warnings: _text(_warningsController),
      sizePrices: {
        for (final size in _sizes)
          if (double.tryParse(_sizePrice(size).text.trim()) case final p?) size: p,
      },
      images: _images,
      isNew: _isNew,
      isOrderable: _isOrderable,
      sizeSet: _sizeSet ?? (await _presetsFuture).sizeSets.where((s) => _sizes.isNotEmpty && _sizes.every(s.sizes.contains)).firstOrNull,
      sizes: _sizes,
      colorIds: _colorIds,
      sizeGuide: _sizeGuide,
      // Follows the category, so the app knows whose product it is.
      supplierId: (await _categoriesFuture).where((c) => c.id == _categoryId).firstOrNull?.supplierId,
      discountPercentage: discountPercentage,
      dealOnly: _isDealOnly,
    );

    final sourceUrl = _sourceUrlController.text.trim();
    final private = ProductPrivate(costPrice: costPrice, sourceUrl: sourceUrl.isEmpty ? null : sourceUrl);

    if (!mounted) return;
    final navigator = Navigator.of(context);
    final cubit = context.read<ProductsCubit>();
    final saving = _isEditing ? cubit.updateProduct(product, private) : cubit.addProduct(product, private);
    if (!widget.dealOnly) return navigator.pop();
    // The deal is created right after — only hand the product back once it exists.
    if (await saving) navigator.pop(product);
  }

  void _delete() {
    showDialog(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: AdminColors.surface,
        child: Padding(
          padding: const EdgeInsets.all(AdminConstants.spacingLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(AdminStrings.deleteConfirm, style: AdminTextStyles.body),
              const SizedBox(height: AdminConstants.spacingLg),
              Row(
                children: [
                  Expanded(
                    child: AdminButton(
                      label: AdminStrings.delete,
                      kind: AdminButtonKind.danger,
                      onPressed: () {
                        context.read<ProductsCubit>().deleteProduct(widget.product!.id);
                        Navigator.of(dialogContext).pop();
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                  const SizedBox(width: AdminConstants.spacingSm),
                  Expanded(
                    child: AdminButton(
                      label: AdminStrings.cancel,
                      kind: AdminButtonKind.secondary,
                      onPressed: () => Navigator.of(dialogContext).pop(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AdminColors.canvas,
      appBar: AppBar(
        backgroundColor: AdminColors.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: AdminColors.gold),
        title: Text(
          _isEditing ? AdminStrings.editProduct : AdminStrings.addProduct,
          style: AdminTextStyles.pageTitle,
        ),
        actions: [
          if (_isEditing)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AdminColors.danger),
              onPressed: _delete,
            ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AdminConstants.maxContentWidth),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AdminConstants.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ===== معلومات أساسية =====
                AdminCard(
                  title: AdminStrings.basicInfo,
                  child: Column(
                    children: [
                      AdminField(
                        label: AdminStrings.productName,
                        isRequired: true,
                        child: AdminTextInput(controller: _nameController),
                      ),
                      // Gifts and deal-only products have no category — they're
                      // listed by pricing / by their deal.
                      if (_hasCatalogFields)
                      AdminField(
                        label: AdminStrings.productCategory,
                        child: FutureBuilder<List<Category>>(
                          future: _categoriesFuture,
                          builder: (context, snapshot) {
                            if (!snapshot.hasData) return const CircularProgressIndicator();
                            final categories = [
                              for (final c in snapshot.data!)
                                if (_offers(c)) c,
                            ];
                            final selected = categories.where((c) => c.id == _categoryId).firstOrNull;
                            final filters = selected?.filters ?? const <ProductFilter>[];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                AdminDropdown<Category>(
                                  value: selected,
                                  items: categories,
                                  labelOf: (c) => c.name,
                                  hint: AdminStrings.selectCategory,
                                  onChanged: (c) => setState(() {
                                    _categoryId = c?.id;
                                    _filterId = null;
                                  }),
                                ),
                                if (filters.isNotEmpty) ...[
                                  const SizedBox(height: AdminConstants.spacingMd),
                                  AdminField(
                                    label: AdminStrings.productFilter,
                                    child: AdminDropdown<ProductFilter>(
                                      value: filters.where((f) => f.id == _filterId).firstOrNull,
                                      items: filters,
                                      labelOf: (f) => f.name,
                                      hint: AdminStrings.selectFilter,
                                      onChanged: (f) => setState(() => _filterId = f?.id),
                                    ),
                                  ),
                                ],
                              ],
                            );
                          },
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(AdminStrings.productIsNew, style: AdminTextStyles.label),
                          Switch(
                            value: _isNew,
                            activeThumbColor: AdminColors.gold,
                            onChanged: (v) => setState(() => _isNew = v),
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(AdminStrings.productOrderable, style: AdminTextStyles.label),
                                Text(AdminStrings.productOrderableHint, style: AdminTextStyles.caption),
                              ],
                            ),
                          ),
                          Switch(
                            value: _isOrderable,
                            activeThumbColor: AdminColors.gold,
                            onChanged: (v) => setState(() => _isOrderable = v),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AdminConstants.spacingLg),

                // ===== التسعير والمخزون =====
                AdminCard(
                  title: AdminStrings.pricingAndStock,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: AdminField(
                              label: _isGift ? AdminStrings.productPricePoints : AdminStrings.productPrice,
                              isRequired: true,
                              child: AdminTextInput(
                                controller: _priceController,
                                keyboardType: TextInputType.number,
                              ),
                            ),
                          ),
                          const SizedBox(width: AdminConstants.spacingMd),
                          Expanded(
                            child: AdminField(
                              label: AdminStrings.productCostPrice,
                              child: AdminTextInput(
                                controller: _costPriceController,
                                keyboardType: TextInputType.number,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AdminConstants.spacingMd),
                      Row(
                        children: [
                          Expanded(
                            child: AdminField(
                              label: AdminStrings.supplyShippingLabel,
                              child: AdminTextInput(
                                controller: _shippingPriceController,
                                keyboardType: TextInputType.number,
                              ),
                            ),
                          ),
                          const SizedBox(width: AdminConstants.spacingMd),
                          Expanded(
                            child: AdminField(
                              label: AdminStrings.productStock,
                              hint: AdminStrings.productStockHint,
                              child: AdminTextInput(
                                controller: _stockController,
                                keyboardType: TextInputType.number,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AdminConstants.spacingMd),
                      AdminField(
                        label: AdminStrings.productSourceUrl,
                        child: AdminTextInput(
                          controller: _sourceUrlController,
                          keyboardType: TextInputType.url,
                          hint: 'https://',
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.open_in_new, color: AdminColors.gold),
                            tooltip: AdminStrings.openLink,
                            onPressed: _openSourceUrl,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AdminConstants.spacingLg),

                // ===== الصور =====
                AdminCard(
                  title: AdminStrings.productImages,
                  child: AdminImagePicker(
                    images: _images,
                    onChanged: (imgs) => setState(() => _images = imgs),
                  ),
                ),
                const SizedBox(height: AdminConstants.spacingLg),

                // ===== المتغيرات =====
                FutureBuilder<CatalogPresets>(
                  future: _presetsFuture,
                  builder: (context, snap) {
                    if (!snap.hasData) return const Center(child: CircularProgressIndicator());
                    final presets = snap.data!;
                    return ProductVariantsSection(
                      presets: presets,
                      sizeSet: _matchSizeSet(presets),
                      selectedSizes: _sizes,
                      selectedColorIds: _colorIds,
                      sizeGuide: _sizeGuide,
                      onSizeSetChanged: (set) => setState(() => _sizeSet = set),
                      onSizesChanged: (sizes) => setState(() => _sizes = sizes),
                      onColorsChanged: (ids) => setState(() => _colorIds = ids),
                      onSizeGuideChanged: (guide) => setState(() => _sizeGuide = guide),
                    );
                  },
                ),
                const SizedBox(height: AdminConstants.spacingLg),

                if (_sizes.isNotEmpty && !_isGift) ...[
                  AdminCard(
                    title: AdminStrings.sizePrices,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AdminStrings.sizePricesHint, style: AdminTextStyles.caption),
                        const SizedBox(height: AdminConstants.spacingMd),
                        Wrap(
                          spacing: AdminConstants.spacingMd,
                          runSpacing: AdminConstants.spacingSm,
                          children: [
                            for (final size in _sizes)
                              SizedBox(
                                width: 160,
                                child: AdminField(
                                  label: size,
                                  child: AdminTextInput(
                                    controller: _sizePrice(size),
                                    keyboardType: TextInputType.number,
                                    hint: _priceController.text,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AdminConstants.spacingLg),
                ],

                // ===== التفاصيل (مع ترقيم تلقائي) =====
                AdminCard(
                  title: AdminStrings.details,
                  child: Column(
                    children: [
                      AdminField(
                        label: AdminStrings.productDescription,
                        child: AdminTextInput(
                          controller: _descriptionController,
                          maxLines: 3,
                        ),
                      ),
                      AdminField(
                        label: AdminStrings.productIngredients,
                        child: AdminTextInput(
                          controller: _ingredientsController,
                          maxLines: 5,
                          onChanged: (_) => _applyNumbering(_ingredientsController),
                        ),
                      ),
                      AdminField(
                        label: AdminStrings.productBenefits,
                        child: AdminTextInput(
                          controller: _benefitsController,
                          maxLines: 5,
                          onChanged: (_) => _applyNumbering(_benefitsController),
                        ),
                      ),
                      AdminField(
                        label: AdminStrings.productUsage,
                        child: AdminTextInput(
                          controller: _usageController,
                          maxLines: 5,
                          onChanged: (_) => _applyNumbering(_usageController),
                        ),
                      ),
                      AdminField(
                        label: AdminStrings.productWarnings,
                        child: AdminTextInput(controller: _warningsController, maxLines: 4),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AdminConstants.spacingLg),

                // ===== الخصم (منتجات المتجر فقط) =====
                if (_hasCatalogFields) ...[
                AdminCard(
                  title: AdminStrings.productDiscount,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AdminField(
                        label: AdminStrings.dealDiscount,
                        hint: AdminStrings.productDiscountHint,
                        child: AdminTextInput(
                          controller: _discountController,
                          keyboardType: TextInputType.number,
                          hint: '0 - 100',
                        ),
                      ),
                      if (double.tryParse(_discountController.text) != null &&
                          double.tryParse(_priceController.text) != null)
                        Padding(
                          padding: const EdgeInsets.only(top: AdminConstants.spacingSm),
                          child: Text(
                            '${AdminStrings.dealPreview}: \$${(double.parse(_priceController.text) * (1 - double.parse(_discountController.text) / 100)).toStringAsFixed(2)}',
                            style: AdminTextStyles.caption.copyWith(color: AdminColors.gold),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AdminConstants.spacingLg),
                ],
                AdminButton(label: AdminStrings.save, onPressed: _privateLoaded ? _save : null),
                const SizedBox(height: AdminConstants.spacingLg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}