import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/enums.dart';
import '../../settings/controllers/settings_controller.dart';
import '../controllers/analytics_controller.dart';

class FinancialSummaryCard extends StatelessWidget {
  const FinancialSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final analyticsController = Get.find<AnalyticsController>();
    final settingsController = Get.find<SettingsController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      final symbol = settingsController.currencySymbol.value;
      final income = analyticsController.monthlyIncome;
      final expense = analyticsController.monthlyExpense;
      final netSavings = analyticsController.monthlyNetSavings;
      final topCat = analyticsController.topExpenseCategory;
      final avgDaily = analyticsController.averageDailySpending;

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monthly Financial Summary',
              style: AppTypography.titleMedium.copyWith(
                color: isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            _buildMetricRow(
              context: context,
              label: 'Total Income',
              value: CurrencyFormatter.format(income, symbol: symbol),
              color: isDark ? AppColors.darkIncome : AppColors.income,
              icon: Icons.arrow_downward,
            ),
            const Divider(height: 20),
            _buildMetricRow(
              context: context,
              label: 'Total Expenses',
              value: CurrencyFormatter.format(expense, symbol: symbol),
              color: AppColors.expenseFor(isDark),
              icon: Icons.arrow_upward,
            ),
            const Divider(height: 20),
            _buildMetricRow(
              context: context,
              label: 'Net Savings',
              value: CurrencyFormatter.format(netSavings, symbol: symbol),
              color: netSavings >= 0
                  ? (isDark ? AppColors.darkIncome : AppColors.income)
                  : AppColors.expenseFor(isDark),
              icon: Icons.savings_outlined,
            ),
            const Divider(height: 20),
            _buildMetricRow(
              context: context,
              label: 'Highest Expense Category',
              value: topCat != null
                  ? '${topCat.category.displayName} (${topCat.percentage.toStringAsFixed(1)}%)'
                  : 'N/A',
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
              icon: Icons.pie_chart_outline,
            ),
            const Divider(height: 20),
            _buildMetricRow(
              context: context,
              label: 'Average Daily Spending',
              value: CurrencyFormatter.format(avgDaily, symbol: symbol),
              color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
              icon: Icons.calendar_today_outlined,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildMetricRow({
    required BuildContext context,
    required String label,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: AppTypography.bodyMedium.copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.textSecondary,
            ),
          ),
        ),
        Text(
          value,
          style: AppTypography.monetaryMedium.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
