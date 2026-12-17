import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/enums.dart';
import '../../../data/models/transaction_model.dart';
import '../../settings/controllers/settings_controller.dart';

class TransactionTile extends StatelessWidget {
  final TransactionModel transaction;
  final VoidCallback? onTap;

  const TransactionTile({super.key, required this.transaction, this.onTap});

  @override
  Widget build(BuildContext context) {
    final settingsController = Get.find<SettingsController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      final symbol = settingsController.currencySymbol.value;

      return InkWell(
        onTap:
            onTap ??
            () {
              Get.toNamed(
                AppRoutes.transactionDetails,
                arguments: {'transaction': transaction},
              );
            },
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: transaction.isIncome
                      ? AppColors.incomeContainerFor(isDark)
                      : AppColors.expenseContainerFor(isDark),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  transaction.category.icon,
                  size: 20,
                  color: transaction.isIncome
                      ? AppColors.incomeFor(isDark)
                      : AppColors.expenseFor(isDark),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction.title,
                      style: AppTypography.titleMedium.copyWith(
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Text(
                          transaction.category.displayName,
                          style: AppTypography.bodyMedium.copyWith(
                            fontSize: 12,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '•',
                          style: TextStyle(
                            fontSize: 10,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          DateFormatter.formatShort(transaction.date),
                          style: AppTypography.bodyMedium.copyWith(
                            fontSize: 12,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${transaction.isIncome ? '+' : '-'}${CurrencyFormatter.format(transaction.amount, symbol: symbol)}',
                style: AppTypography.monetaryMedium.copyWith(
                  color: transaction.isIncome
                      ? AppColors.incomeFor(isDark)
                      : AppColors.expenseFor(isDark),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
