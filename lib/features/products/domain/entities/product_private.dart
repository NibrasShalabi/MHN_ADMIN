import 'package:equatable/equatable.dart';


/// Admin-only product data, stored in `productsPrivate/{productId}`.
///
/// `products` is world-readable, so anything here must never live there —
/// the client app can't read this collection at all (see firestore.rules).
class ProductPrivate extends Equatable {
  final double? costPrice;

  /// Where the item is sourced from — opened by the admin, never shown to customers.
  final String? sourceUrl;

  const ProductPrivate({this.costPrice, this.sourceUrl});

  static const empty = ProductPrivate();

  @override
  List<Object?> get props => [costPrice, sourceUrl];
}
