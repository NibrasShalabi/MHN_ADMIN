import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import '../../../fitness/data/repository/fitness_repository.dart';
import '../../../loyalty/data/repository/loyalty_repository.dart';
import '../../../orders/data/repository/orders_repository.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../products/data/repository/products_repository.dart';
import '../../../products/domain/entities/product.dart';
import '../../../products/domain/entities/product_private.dart';
import '../../../suggestions/data/repository/suggestions_repository.dart';
import '../../../suppliers/data/repository/suppliers_repository.dart';
import '../../../support/data/repository/support_repository.dart';
import '../../../support/domain/entities/support_message.dart';
import '../../domain/entities/analytics_data.dart';
import 'analytics_repository.dart';

/// What the analytics page shows, from real data:
/// - Orders of the last [window] days; cancelled ones count only as
///   cancelled (not in revenue, profit, best sellers or customers).
/// - Profit per order line: (price the customer paid − cost) × quantity.
/// - Products are read only for what was ordered (by id), counts use
///   count() — the cost stays flat however big the catalog gets.
/// - Users: a count of the users collection; new users per day from
///   their sign-up date.
class FirebaseAnalyticsRepository implements AnalyticsRepository {
  final FirebaseFirestore _db;
  final LoyaltyRepository _loyaltyRepository;
  final OrdersRepository _ordersRepository;
  final SupportRepository _supportRepository;
  final SuggestionsRepository _suggestionsRepository;
  final ProductsRepository _productsRepository;
  final FitnessRepository _fitnessRepository;
  final SuppliersRepository _suppliersRepository;

  FirebaseAnalyticsRepository(
      this._db,
      this._loyaltyRepository,
      this._ordersRepository,
      this._supportRepository,
      this._suggestionsRepository,
      this._productsRepository,
      this._fitnessRepository,
      this._suppliersRepository,
      );

  /// Analytics covers this window, so its cost stays flat as orders grow.
  static const Duration window = Duration(days: 90);

  List<RankedEntry> _rank(Map<String, num> totals, {int take = 5}) {
    return (totals.entries
        .map((e) => RankedEntry(name: e.key, value: e.value))
        .where((e) => e.value > 0)
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value)))
        .take(take)
        .toList();
  }

  @override
  Future<int> totalUsers() async => (await _db.collection('users').count().get()).count ?? 0;

  /// Sign-up times of users who joined in the last 30 days.
  Future<List<DateTime>> _recentSignups() async {
    final since = DateTime.now().subtract(const Duration(days: 30));
    final snap = await _db.collection('users').where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(since)).get();
    return [for (final d in snap.docs) if (d.data()['createdAt'] case final Timestamp t) t.toDate()];
  }

  Future<int> _count(Query<Map<String, dynamic>> q) async => (await q.count().get()).count ?? 0;

  @override
  Future<AnalyticsData> getAnalytics() async {
    final results = await Future.wait<Object?>([
      _ordersRepository.getOrdersSince(DateTime.now().subtract(window)),
      _supportRepository.getMessages(),
      _suggestionsRepository.getSuggestions(),
      _suppliersRepository.getSuppliers(),
      _loyaltyRepository.getTransactions(),
      _fitnessRepository.getSubmissions(),
      totalUsers(),
      _recentSignups(),
      _productsRepository.count(),
      _productsRepository.countOutOfStock(),
      _count(_db.collection('importDrafts')),
      _db.collection('categories').get(),
    ]);

    final allOrders = results[0] as List<Order>;
    final support = results[1] as List;
    final suggestions = results[2] as List;
    final suppliers = results[3] as List;
    final loyaltyTxs = results[4] as List;
    final submissions = results[5] as List;
    final userCount = results[6] as int;
    final signups = results[7] as List<DateTime>;
    final categoryNames = {
      for (final d in (results[11] as QuerySnapshot<Map<String, dynamic>>).docs) d.id: '${d.data()['name'] ?? d.id}',
    };

    // Cancelled orders are counted as cancelled, and nowhere else.
    final orders = allOrders.where((o) => o.status != OrderStatus.cancelled).toList();
    final orderedIds = {for (final o in orders) for (final i in o.items) i.productId};
    final ordered = await Future.wait([
      _productsRepository.getByIds(orderedIds),
      _productsRepository.getPrivateByIds(orderedIds),
    ]);
    final productById = {for (final p in ordered[0] as List<Product>) p.id: p};
    final privateById = ordered[1] as Map<String, ProductPrivate>;

    // ===== Money =====
    final totalRevenue = orders.fold<double>(0, (s, o) => s + o.totalPrice);
    var netProfit = 0.0;
    var uncostedRevenue = 0.0;
    final productUnits = <String, num>{};
    final categoryUnits = <String, num>{};
    final supplierNameById = {for (final s in suppliers) s.id: s.name};
    final supplierUnits = <String, num>{};
    for (final o in orders) {
      for (final i in o.items) {
        productUnits.update(i.productName, (v) => v + i.quantity, ifAbsent: () => i.quantity);
        final product = productById[i.productId];
        if (product?.category case final c?) {
          categoryUnits.update(categoryNames[c] ?? c, (v) => v + i.quantity, ifAbsent: () => i.quantity);
        }
        if (product?.supplierId case final s?) {
          supplierUnits.update(supplierNameById[s] ?? s, (v) => v + i.quantity, ifAbsent: () => i.quantity);
        }
        if (i.isPoints) continue;
        final cost = privateById[i.productId]?.costPrice;
        if (cost == null) {
          uncostedRevenue += i.unitPrice * i.quantity;
        } else {
          netProfit += (i.unitPrice - cost) * i.quantity;
        }
      }
    }

    // ===== Customers =====
    final orderCounts = <String, num>{};
    final orderSpend = <String, num>{};
    for (final o in orders) {
      orderCounts.update(o.customerName, (v) => v + 1, ifAbsent: () => 1);
      orderSpend.update(o.customerName, (v) => v + o.totalPrice, ifAbsent: () => o.totalPrice);
    }
    final complaintCounts = <String, num>{};
    final activity = <String, num>{};
    for (final m in support) {
      if (m.topic == SupportTopic.complaint) {
        complaintCounts.update(m.sentBy, (v) => v + 1, ifAbsent: () => 1);
      }
      activity.update(m.sentBy, (v) => v + 1, ifAbsent: () => 1);
    }
    for (final s in suggestions) {
      activity.update(s.suggestedBy, (v) => v + 1, ifAbsent: () => 1);
    }
    for (final e in orderCounts.entries) {
      activity.update(e.key, (v) => v + e.value, ifAbsent: () => e.value);
    }

    // ===== Fitness =====
    final programCounts = <String, num>{};
    for (final s in submissions) {
      programCounts.update(s.programTitle, (v) => v + 1, ifAbsent: () => 1);
    }

    // ===== Loyalty =====
    final loyaltyTotals = <String, int>{};
    final loyaltyNames = <String, String>{};
    for (final t in loyaltyTxs) {
      loyaltyTotals.update(t.userPhone, (v) => v + (t.points as int), ifAbsent: () => t.points as int);
      loyaltyNames[t.userPhone] = t.userName;
    }

    final topProducts = _rank(productUnits);
    return AnalyticsData(
      daily: _buildDaily(allOrders, signups),
      topCategories: _rank(categoryUnits),
      topProducts: topProducts,
      topLoyaltyEarners: _rank(loyaltyTotals.map((phone, points) => MapEntry(loyaltyNames[phone] ?? phone, points))),
      totalUsers: userCount,
      netProfit: netProfit,
      uncostedRevenue: uncostedRevenue,
      averageOrderValue: orders.isEmpty ? 0.0 : totalRevenue / orders.length,
      topOrderingCustomers: _rank(orderCounts),
      topSpendingCustomers: _rank(orderSpend),
      topComplainingCustomers: _rank(complaintCounts),
      mostActiveCustomers: _rank(activity),
      topSellingSuppliers: _rank(supplierUnits),
      topPrograms: _rank(programCounts),
      productCount: results[8] as int,
      outOfStockCount: results[9] as int,
      draftCount: results[10] as int,
      mostOrderedProduct: topProducts.firstOrNull,
    );
  }

  /// The last 30 days. Revenue leaves cancelled orders out.
  List<DailyPoint> _buildDaily(List<Order> orders, List<DateTime> signups) {
    final now = DateTime.now();
    bool same(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;
    return List.generate(30, (i) {
      final day = now.subtract(Duration(days: 29 - i));
      final dayOrders = orders.where((o) => same(o.orderDate, day)).toList();
      return DailyPoint(
        date: day,
        orders: dayOrders.length,
        completed: dayOrders.where((o) => o.status == OrderStatus.delivered).length,
        cancelled: dayOrders.where((o) => o.status == OrderStatus.cancelled).length,
        revenue: dayOrders.where((o) => o.status != OrderStatus.cancelled).fold<double>(0, (s, o) => s + o.totalPrice),
        newUsers: signups.where((d) => same(d, day)).length,
      );
    });
  }
}
