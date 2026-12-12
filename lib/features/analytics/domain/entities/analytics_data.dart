import 'package:equatable/equatable.dart';

class DailyPoint extends Equatable {
  final DateTime date;
  final int orders;
  final int completed;
  final int cancelled;
  final double revenue;
  final int newUsers;

  const DailyPoint({
    required this.date,
    required this.orders,
    required this.completed,
    required this.cancelled,
    required this.revenue,
    required this.newUsers,
  });

  @override
  List<Object?> get props => [date, orders, completed, cancelled, revenue, newUsers];
}

class RankedEntry extends Equatable {
  final String name;
  final num value;

  const RankedEntry({required this.name, required this.value});

  @override
  List<Object?> get props => [name, value];
}

class AnalyticsData extends Equatable {
  final List<DailyPoint> daily;
  final List<RankedEntry> topCategories;
  final List<RankedEntry> topProducts;
  final List<RankedEntry> topLoyaltyEarners;
  final int totalUsers;

  /// Per order line: (what the customer actually paid − cost) × quantity,
  /// cancelled orders left out — so fire/spark deal prices count as sold.
  /// Lines whose product has no cost price aren't in it; [uncostedRevenue]
  /// says how much revenue that is.
  final double netProfit;
  final double uncostedRevenue;
  final double averageOrderValue;

  // Customers (8.3)
  final List<RankedEntry> topOrderingCustomers;
  final List<RankedEntry> topSpendingCustomers;
  final List<RankedEntry> topComplainingCustomers;
  final List<RankedEntry> mostActiveCustomers;

  // Suppliers (8.3) — placeholder: there's no supplier CRUD yet to
  // attribute real sales to, so this stays empty until that exists
  // rather than showing invented numbers.
  final List<RankedEntry> topSellingSuppliers;

  // Fitness (8.3) — only the part that's honestly measurable from data
  // that exists. "Form completion rate" and "most-viewed supplements"
  // would need client-side view/drop-off tracking, which nothing in
  // this app currently records — showing a number for those would be
  // decoration, not a stat.
  final List<RankedEntry> topPrograms;
  // Catalog
  final int productCount;
  final int outOfStockCount;
  final int draftCount;
  final RankedEntry? mostOrderedProduct;

  const AnalyticsData({
    this.daily = const [],
    this.topCategories = const [],
    this.topProducts = const [],
    this.topLoyaltyEarners = const [],
    this.totalUsers = 0,
    this.netProfit = 0,
    this.uncostedRevenue = 0,
    this.averageOrderValue = 0,
    this.topOrderingCustomers = const [],
    this.topSpendingCustomers = const [],
    this.topComplainingCustomers = const [],
    this.mostActiveCustomers = const [],
    this.topSellingSuppliers = const [],
    this.topPrograms = const [],
    this.productCount = 0,
    this.outOfStockCount = 0,
    this.draftCount = 0,
    this.mostOrderedProduct,
  });

  @override
  List<Object?> get props => [
    daily,
    topCategories,
    topProducts,
    topLoyaltyEarners,
    totalUsers,
    netProfit,
    uncostedRevenue,
    averageOrderValue,
    topOrderingCustomers,
    topSpendingCustomers,
    topComplainingCustomers,
    mostActiveCustomers,
    topSellingSuppliers,
    topPrograms,
    productCount,
    outOfStockCount,
    draftCount,
    mostOrderedProduct,
  ];
}