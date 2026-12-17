import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/enums.dart';
import '../../settings/controllers/settings_controller.dart';
import '../controllers/analytics_controller.dart';

class CategoryDoughnutChart extends StatelessWidget {
  const CategoryDoughnutChart({super.key});

  static const List<Color> _categoryColors = [
    Color(0xFFD87665),
    Color(0xFFD89358),
    Color(0xFFC1A54E),
    Color(0xFF63A995),
    Color(0xFF6B9BB9),
    Color(0xFF8B79B2),
    Color(0xFF729777),
    Color(0xFFB86F84),
    Color(0xFF829294),
    Color(0xFFA8799B),
  ];

  @override
  Widget build(BuildContext context) {
    final analyticsController = Get.find<AnalyticsController>();
    final settingsController = Get.find<SettingsController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      final symbol = settingsController.currencySymbol.value;
      final spendings = analyticsController.categorySpendings;
      final totalSpending = spendings.fold<double>(
        0,
        (sum, item) => sum + item.amount,
      );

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
              'Category-Wise Spending',
              style: AppTypography.titleMedium.copyWith(
                color: isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            if (spendings.isEmpty) ...[
              Container(
                height: 160,
                alignment: Alignment.center,
                child: Text(
                  'No expense records for selected month.',
                  style: AppTypography.bodyMedium.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                  ),
                ),
              ),
            ] else ...[
              SizedBox(
                height: 190,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    PieChart(
                      PieChartData(
                        sectionsSpace: 3,
                        centerSpaceRadius: 42,
                        sections: List.generate(spendings.length, (index) {
                          final item = spendings[index];
                          final color =
                              _categoryColors[index % _categoryColors.length];
                          return PieChartSectionData(
                            color: color,
                            value: item.amount,
                            title: '',
                            radius: 36,
                          );
                        }),
                      ),
                    ),
                    IgnorePointer(
                      child: SizedBox(
                        width: 82,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'TOTAL SPENT',
                              style: AppTypography.labelSmall.copyWith(
                                fontSize: 8,
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.textSecondary,
                              ),
                              maxLines: 1,
                            ),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                CurrencyFormatter.format(
                                  totalSpending,
                                  symbol: symbol,
                                ),
                                style: AppTypography.titleMedium.copyWith(
                                  fontSize: 12,
                                  color: isDark
                                      ? AppColors.darkTextPrimary
                                      : AppColors.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 12),
              Column(
                children: List.generate(spendings.length, (index) {
                  final item = spendings[index];
                  final color = _categoryColors[index % _categoryColors.length];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6.0),
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(item.category.icon, size: 16, color: color),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            item.category.displayName,
                            style: AppTypography.bodyMedium.copyWith(
                              color: isDark
                                  ? AppColors.darkTextPrimary
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                        Text(
                          CurrencyFormatter.format(item.amount, symbol: symbol),
                          style: AppTypography.monetaryMedium.copyWith(
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 45,
                          child: Text(
                            '${item.percentage.toStringAsFixed(1)}%',
                            textAlign: TextAlign.end,
                            style: AppTypography.labelSmall.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ],
        ),
      );
    });
  }
}
