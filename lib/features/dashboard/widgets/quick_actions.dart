import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../data/models/enums.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final income = AppColors.incomeFor(isDark);
    final expense = AppColors.expenseFor(isDark);

    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () {
              Get.toNamed(
                AppRoutes.transactionAdd,
                arguments: {'type': TransactionType.income},
              );
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.incomeContainerFor(isDark),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: income.withValues(alpha: 0.28)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: income,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.add,
                      size: 16,
                      color: isDark ? AppColors.darkBackground : Colors.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Add Income',
                    style: AppTypography.titleMedium.copyWith(
                      color: income,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: InkWell(
            onTap: () {
              Get.toNamed(
                AppRoutes.transactionAdd,
                arguments: {'type': TransactionType.expense},
              );
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.expenseContainerFor(isDark),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: expense.withValues(alpha: 0.28)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: expense,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.remove,
                      size: 16,
                      color: isDark ? AppColors.darkBackground : Colors.white,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Add Expense',
                    style: AppTypography.titleMedium.copyWith(
                      color: expense,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
