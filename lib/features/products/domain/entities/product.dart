import 'package:equatable/equatable.dart';

import '../../../../core/media/media_image.dart';
import '../../../presets/domain/entities/presets.dart';

/// Points-priced products are what the client's loyalty store lists.
enum ProductPricing { money, points }

class Product extends Equatable {
  final String id;
  final String name;
  final String? category;

  /// One of the selected category's filters (its sub-section), if any.
  final String? filterId;

  /// Follows the category: loyalty-scoped categories sell for points.
  final ProductPricing pricing;

  final double price;

  /// Per-product shipping cost, separate from [price] — optional, most
  /// products won't set it (flat/negotiated delivery fee applies instead).
  final double? shippingPrice;

  /// Set directly on the product (per 8.2), independent of whether its
  /// category is supplier-scoped — the more precise, always-available
  /// signal Analytics uses to attribute sales to a supplier.
  final String? supplierId;

  /// Pieces left; null = not counted — the app sells it without a limit.
  final int? stock;
  final String description;
  final String? ingredients;
  final String? benefits;
  final String? usage;

  /// Safety notes (pregnancy, children, storage…) — supplements and the like.
  final String? warnings;

  /// A size's own price when it differs from [price] (6 pieces vs 12).
  final Map<String, double> sizePrices;
  /// The first is the main image.
  final List<MediaImage> images;
  final bool isNew;
  final bool isOrderable;
  final SizeSet? sizeSet;
  final Set<String> sizes;
  final Set<String> colorIds;
  final SizeGuideTemplate? sizeGuide;
  final double? discountPercentage;

  /// Created for one fire deal: listed nowhere else, and gone from the app
  /// once its deal ends.
  final bool dealOnly;

  const Product({
    required this.id,
    required this.name,
    this.category,
    this.filterId,
    this.pricing = ProductPricing.money,
    required this.price,
    this.shippingPrice,
    this.supplierId,
    this.stock,
    this.description = '',
    this.ingredients,
    this.benefits,
    this.usage,
    this.warnings,
    this.sizePrices = const {},
    this.images = const [],
    this.isNew = false,
    this.isOrderable = true,
    this.sizeSet,
    this.sizes = const {},
    this.colorIds = const {},
    this.sizeGuide,
    this.discountPercentage,
    this.dealOnly = false,
  });

  Product copyWith({
    String? name,
    String? category,
    String? filterId,
    ProductPricing? pricing,
    double? price,
    double? shippingPrice,
    String? supplierId,
    int? stock,
    String? description,
    String? ingredients,
    String? benefits,
    String? usage,
    String? warnings,
    Map<String, double>? sizePrices,
    List<MediaImage>? images,
    bool? isNew,
    bool? isOrderable,
    SizeSet? sizeSet,
    Set<String>? sizes,
    Set<String>? colorIds,
    SizeGuideTemplate? sizeGuide,
    double? discountPercentage,
  }) {
    return Product(
      id: id,
      name: name ?? this.name,
      category: category ?? this.category,
      filterId: filterId ?? this.filterId,
      pricing: pricing ?? this.pricing,
      price: price ?? this.price,
      shippingPrice: shippingPrice ?? this.shippingPrice,
      supplierId: supplierId ?? this.supplierId,
      stock: stock ?? this.stock,
      description: description ?? this.description,
      ingredients: ingredients ?? this.ingredients,
      benefits: benefits ?? this.benefits,
      usage: usage ?? this.usage,
      warnings: warnings ?? this.warnings,
      sizePrices: sizePrices ?? this.sizePrices,
      images: images ?? this.images,
      isNew: isNew ?? this.isNew,
      isOrderable: isOrderable ?? this.isOrderable,
      sizeSet: sizeSet ?? this.sizeSet,
      sizes: sizes ?? this.sizes,
      colorIds: colorIds ?? this.colorIds,
      sizeGuide: sizeGuide ?? this.sizeGuide,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      dealOnly: dealOnly,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    category,
    filterId,
    pricing,
    price,
    shippingPrice,
    supplierId,
    stock,
    description,
    ingredients,
    benefits,
    usage,
    warnings,
    sizePrices,
    images,
    isNew,
    isOrderable,
    sizeSet,
    sizes,
    colorIds,
    sizeGuide,
    discountPercentage,
    dealOnly,
  ];
}