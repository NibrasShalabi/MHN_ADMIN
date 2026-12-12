import 'package:equatable/equatable.dart';

import '../../../categories/domain/entities/category.dart';

import '../../domain/entities/product.dart';

enum ProductsStatus { initial, loading, loaded, error }

class ProductsState extends Equatable {
  final ProductsStatus status;
  final List<Product> products;
  final bool hasMore;
  final bool loadingMore;
  final String? errorMessage;

  /// The category tabs above the list, with how many products each holds.
  final List<Category> categories;
  final Map<String, int> counts;
  final String? categoryId;
  final String? filterId;

  Category? get category => categories.where((c) => c.id == categoryId).firstOrNull;

  const ProductsState({
    this.status = ProductsStatus.initial,
    this.products = const [],
    this.hasMore = false,
    this.loadingMore = false,
    this.errorMessage,
    this.categories = const [],
    this.counts = const {},
    this.categoryId,
    this.filterId,
  });

  ProductsState copyWith({
    ProductsStatus? status,
    List<Product>? products,
    bool? hasMore,
    bool? loadingMore,
    String? errorMessage,
    List<Category>? categories,
    Map<String, int>? counts,
    String? Function()? categoryId,
    String? Function()? filterId,
  }) {
    return ProductsState(
      status: status ?? this.status,
      products: products ?? this.products,
      hasMore: hasMore ?? this.hasMore,
      loadingMore: loadingMore ?? this.loadingMore,
      errorMessage: errorMessage,
      categories: categories ?? this.categories,
      counts: counts ?? this.counts,
      categoryId: categoryId == null ? this.categoryId : categoryId(),
      filterId: filterId == null ? this.filterId : filterId(),
    );
  }

  @override
  List<Object?> get props => [status, products, hasMore, loadingMore, errorMessage, categories, counts, categoryId, filterId];
}
