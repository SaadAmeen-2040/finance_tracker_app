import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/utils/date_formatter.dart';
import '../../navigation/controllers/navigation_controller.dart';
import '../../transactions/controllers/transaction_controller.dart';
import '../widgets/balance_card.dart';
import '../widgets/quick_actions.dart';
import '../widgets/recent_transactions_list.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final txController = Get.find<TransactionController>();
    final navController = Get.find<NavigationController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pocket Finance',
              style: AppTypography.titleLarge,
            ),
            Text(
              DateFormatter.formatMonthYear(DateTime.now()),
              style: AppTypography.bodyMedium.copyWith(
                fontSize: 12,
                color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
            onPressed: () {
              navController.changePage(3); // Navigate to Settings tab
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await txController.loadTransactions();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BalanceCard(),
              const SizedBox(height: 16),
              const QuickActions(),
              const SizedBox(height: 24),
              const RecentTransactionsList(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
