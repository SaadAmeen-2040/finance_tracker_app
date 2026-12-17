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
import '../controllers/transaction_controller.dart';

class TransactionDetailsScreen extends StatelessWidget {
  const TransactionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>?;
    final TransactionModel? initialTx =
        args?['transaction'] as TransactionModel?;
    final txController = Get.find<TransactionController>();
    final settingsController = Get.find<SettingsController>();

    if (initialTx == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Transaction Details')),
        body: const Center(child: Text('Transaction not found')),
      );
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      final symbol = settingsController.currencySymbol.value;
      // Fetch live transaction from list if available
      final tx = txController.transactions.firstWhere(
        (t) => t.id == initialTx.id,
        orElse: () => initialTx,
      );

      return Scaffold(
        appBar: AppBar(
          title: const Text('Transaction Details'),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: 'Edit',
              onPressed: () {
                Get.toNamed(
                  AppRoutes.transactionEdit,
                  arguments: {'transaction': tx},
                );
              },
            ),
            IconButton(
              icon: Icon(
                Icons.delete_outline,
                color: AppColors.expenseFor(isDark),
              ),
              tooltip: 'Delete',
              onPressed: () {
                _showDeleteConfirmationDialog(context, txController, tx.id);
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Header Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.border,
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: tx.isIncome
                            ? AppColors.incomeContainerFor(isDark)
                            : AppColors.expenseContainerFor(isDark),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        tx.category.icon,
                        size: 32,
                        color: tx.isIncome
                            ? AppColors.incomeFor(isDark)
                            : AppColors.expenseFor(isDark),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      tx.title,
                      style: AppTypography.headlineMedium.copyWith(
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${tx.isIncome ? '+' : '-'}${CurrencyFormatter.format(tx.amount, symbol: symbol)}',
                      style: AppTypography.monetaryHeadline.copyWith(
                        color: tx.isIncome
                            ? AppColors.incomeFor(isDark)
                            : AppColors.expenseFor(isDark),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: tx.isIncome
                            ? AppColors.incomeContainerFor(isDark)
                            : AppColors.expenseContainerFor(isDark),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        tx.type.displayName.toUpperCase(),
                        style: AppTypography.labelSmall.copyWith(
                          color: tx.isIncome
                              ? AppColors.incomeFor(isDark)
                              : AppColors.expenseFor(isDark),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Detailed Info Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.border,
                  ),
                ),
                child: Column(
                  children: [
                    _buildDetailRow(
                      context: context,
                      label: 'Category',
                      value: tx.category.displayName,
                      icon: Icons.category_outlined,
                    ),
                    const Divider(height: 24),
                    _buildDetailRow(
                      context: context,
                      label: 'Date',
                      value: DateFormatter.formatDisplay(tx.date),
                      icon: Icons.calendar_today_outlined,
                    ),
                    const Divider(height: 24),
                    _buildDetailRow(
                      context: context,
                      label: 'Notes',
                      value: tx.notes != null && tx.notes!.isNotEmpty
                          ? tx.notes!
                          : 'No notes provided',
                      icon: Icons.notes_outlined,
                    ),
                    const Divider(height: 24),
                    _buildDetailRow(
                      context: context,
                      label: 'Created At',
                      value: DateFormatter.formatDisplayWithTime(tx.createdAt),
                      icon: Icons.access_time_outlined,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildDetailRow({
    required BuildContext context,
    required String label,
    required String value,
    required IconData icon,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTypography.labelSmall.copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: AppTypography.bodyLarge.copyWith(
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showDeleteConfirmationDialog(
    BuildContext context,
    TransactionController txController,
    String id,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Transaction'),
        content: const Text(
          'Are you sure you want to delete this transaction? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.expenseFor(isDark),
              foregroundColor: isDark ? AppColors.darkBackground : Colors.white,
            ),
            onPressed: () async {
              Navigator.of(ctx).pop();
              final success = await txController.deleteTransaction(id);
              if (success) {
                Get.back();
                Get.snackbar(
                  'Deleted',
                  'Transaction deleted successfully',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: AppColors.expenseFor(isDark),
                  colorText: isDark ? AppColors.darkBackground : Colors.white,
                );
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
