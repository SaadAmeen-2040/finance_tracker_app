import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_typography.dart';
import '../../../core/utils/date_formatter.dart';
import '../controllers/analytics_controller.dart';
import '../widgets/category_doughnut_chart.dart';
import '../widgets/financial_summary_card.dart';
import '../widgets/income_expense_bar_chart.dart';
import '../widgets/spending_line_chart.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final analyticsController = Get.find<AnalyticsController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Analytics'),
        actions: [
          Obx(() {
            final date = analyticsController.selectedMonth.value;
            return TextButton.icon(
              icon: const Icon(Icons.calendar_month_outlined, size: 18),
              label: Text(
                DateFormatter.formatMonthYear(date),
                style: AppTypography.labelSmall.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: date,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                  initialDatePickerMode: DatePickerMode.year,
                );
                if (picked != null) {
                  analyticsController.setSelectedMonth(picked);
                }
              },
            );
          }),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            FinancialSummaryCard(),
            SizedBox(height: 16),
            CategoryDoughnutChart(),
            SizedBox(height: 16),
            IncomeExpenseBarChart(),
            SizedBox(height: 16),
            SpendingLineChart(),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
