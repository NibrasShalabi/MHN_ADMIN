import '../../../../core/bloc/safe_cubit.dart';

import '../../../analytics/data/repository/analytics_repository.dart';
import '../../../fitness/data/repository/fitness_repository.dart';
import '../../../fitness/domain/entities/fitness_submission.dart';
import '../../../orders/data/repository/orders_repository.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../products/data/repository/products_repository.dart';
import '../../../suggestions/data/repository/suggestions_repository.dart';
import '../../../suggestions/domain/entities/product_suggestion.dart';
import '../../../support/data/repository/support_repository.dart';
import '../../../support/domain/entities/support_message.dart';
import '../../domain/entities/dashboard_summary.dart';
import 'dashboard_state.dart';
import '../../../../core/error/admin_error.dart';
import '../../../analytics/data/repository/firebase_analytics_repository.dart';

class DashboardCubit extends SafeCubit<DashboardState> {
  final OrdersRepository _ordersRepository;
  final SuggestionsRepository _suggestionsRepository;
  final SupportRepository _supportRepository;
  final ProductsRepository _productsRepository;
  final FitnessRepository _fitnessRepository;
  final AnalyticsRepository _analyticsRepository;

  DashboardCubit({
    required this._ordersRepository,
    required this._suggestionsRepository,
    required this._supportRepository,
    required this._productsRepository,
    required this._fitnessRepository,
    required this._analyticsRepository,
  }) : super(const DashboardState());

  Future<void> load() async {
    if (isClosed) return;
    emit(state.copyWith(status: DashboardStatus.loading));
    try {
      // Same window as analytics, so both share one cached read.
      final orders = await _ordersRepository.getOrdersSince(DateTime.now().subtract(FirebaseAnalyticsRepository.window));
      final pending = await _ordersRepository.countByStatus(OrderStatus.pending);
      final suggestions = await _suggestionsRepository.getSuggestions();
      final support = await _supportRepository.getMessages();
      final outOfStock = await _productsRepository.countOutOfStock();
      final submissions = await _fitnessRepository.getSubmissions();
      final users = await _analyticsRepository.totalUsers();

      final now = DateTime.now();
      bool isToday(DateTime d) =>
          d.year == now.year && d.month == now.month && d.day == now.day;

      final todayOrders = orders.where((o) => isToday(o.orderDate)).toList();
      final sortedOrders = [...orders]
        ..sort((a, b) => b.orderDate.compareTo(a.orderDate));

      final summary = DashboardSummary(
        pendingOrders: pending,
        unreviewedSuggestions: suggestions.where((s) => s.status == SuggestionStatus.underReview).length,
        openSupportMessages: support.where((m) => m.status == SupportStatus.open).length,
        outOfStockProducts: outOfStock,
        // New ones only — cancelled or contacted ones are handled.
        fitnessSubmissions: submissions.where((s) => s.status == SubmissionStatus.pending).length,
        todayOrders: todayOrders.length,
        todayRevenue: todayOrders.fold(0, (sum, o) => sum + o.totalPrice),
        completedOrdersToday: todayOrders.where((o) => o.status == OrderStatus.delivered).length,
        approxUsers: users,
        recentOrders: sortedOrders.take(5).toList(),
      );

      if (!isClosed) emit(state.copyWith(status: DashboardStatus.loaded, summary: summary));
    } catch (e) {
      if (!isClosed) emit(state.copyWith(status: DashboardStatus.error, errorMessage: AdminError.message(e)));
    }
  }
}