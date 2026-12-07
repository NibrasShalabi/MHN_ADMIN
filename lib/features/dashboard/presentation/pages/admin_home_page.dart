import '../../../messages/presentation/pages/messages_page.dart';
import '../../../payments/presentation/pages/payment_settings_page.dart';
import '../../../shipping/presentation/pages/shipping_page.dart';
import 'package:flutter/material.dart';

import '../../../app_update/presentation/app_update_page.dart';
import '../../../../core/constants/admin_constants.dart';
import '../../../../core/widgets/admin_shell.dart';
import '../../../analytics/presentation/pages/analytics_page.dart';
import '../../../deals/presentation/pages/deals_admin_page.dart';
import '../../../categories/presentation/pages/categories_page.dart';
import '../../../fitness/presentation/pages/fitness_page.dart';
import '../../../loyalty/presentation/pages/loyalty_page.dart';
import '../../../orders/presentation/pages/orders_page.dart';
import '../../../presets/presentation/pages/presets_page.dart';
import '../../../home_banners/presentation/pages/promo_banners_page.dart';
import '../../../review/presentation/pages/reviews_page.dart';
import '../../../suppliers/presentation/pages/suppliers_page.dart';
import '../../../products/presentation/pages/products_page.dart';
import '../../../product_import/presentation/pages/product_import_page.dart';
import '../../../suggestions/presentation/pages/suggestions_page.dart';
import '../../../support/presentation/pages/support_page.dart';
import '../../domain/entities/admin_section.dart';
import 'dashboard_page.dart';
import '../../../../core/constants/admin_strings.dart';
import '../../../../core/data/admin_cache.dart';
import '../../../../core/theme/admin_colors.dart';

/// Hosts the shell and swaps the body by section.
///
/// Sections are filled in one at a time; anything not built yet renders a
/// clearly-labelled stub rather than an empty screen, so it's obvious at a
/// glance what's done and what isn't.
class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  AdminSection _section = AdminSection.dashboard;

  /// Bumped by the refresh button: the section is rebuilt from scratch and
  /// re-reads everything, bypassing the 2-minute cache.
  int _refresh = 0;

  void _reload() {
    AdminCache.clear();
    setState(() => _refresh++);
  }

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      items: AdminSection.values
          .map((s) => AdminNavItem(id: s.name, label: s.label, icon: s.icon))
          .toList(),
      selectedId: _section.name,
      onSelect: (id) => setState(
            () => _section = AdminSection.values.firstWhere((s) => s.name == id),
      ),
      title: _section.label,
      actions: [
        IconButton(
          tooltip: AdminStrings.refresh,
          icon: const Icon(Icons.refresh_rounded, color: AdminColors.gold),
          onPressed: _reload,
        ),
      ],
      child: _SectionBody(
        key: ValueKey('${_section.name}-$_refresh'),
        section: _section,
        onNavigate: (s) => setState(() => _section = s),
      ),    );
  }
}

class _SectionBody extends StatelessWidget {
  final AdminSection section;
  final ValueChanged<AdminSection> onNavigate;

  const _SectionBody({super.key, required this.section, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AdminConstants.spacingLg),
      child: switch (section) {
        AdminSection.dashboard => DashboardPage(onNavigate: onNavigate),
        AdminSection.products => const ProductsPage(),
        AdminSection.productImport => const ProductImportPage(),
        AdminSection.orders => const OrdersPage(),
        AdminSection.shipping => const ShippingPage(),
        AdminSection.payments => const PaymentSettingsPage(),
        AdminSection.messages => const MessagesPage(),
        AdminSection.categories => const CategoriesPage(),
        AdminSection.suggestions => const SuggestionsPage(),
        AdminSection.support => const SupportPage(),
        AdminSection.fitness => const FitnessPage(),
        AdminSection.loyalty => const LoyaltyPage(),
        AdminSection.presets => const PresetsPage(),
        AdminSection.homeBanners => const PromoBannersPage(),
        AdminSection.suppliers => const SuppliersPage(),
        AdminSection.analytics => const AnalyticsPage(),
        AdminSection.deals => const DealsAdminPage(),
        AdminSection.reviews => const ReviewsPage(),
        AdminSection.appUpdate => const AppUpdatePage(),
      },
    );
  }
}
