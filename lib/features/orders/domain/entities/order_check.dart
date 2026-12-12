import 'package:equatable/equatable.dart';

/// Totals re-computed from today's products and promotions, compared with
/// what the order says the customer owes. Delivery isn't in it: Al-Qadmous
/// collects that from the customer on receipt.
class OrderCheck extends Equatable {
  final double expectedItems;
  final double expectedSupplyShipping;

  const OrderCheck({required this.expectedItems, required this.expectedSupplyShipping});

  double get expectedTotal => expectedItems + expectedSupplyShipping;

  /// Rounding differences of under 1 are ignored.
  bool matches(double total) => (expectedTotal - total).abs() < 1;

  @override
  List<Object?> get props => [expectedItems, expectedSupplyShipping];
}
