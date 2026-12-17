import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../controllers/transaction_controller.dart';

class TransactionFilterBar extends StatelessWidget {
  const TransactionFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final txController = Get.find<TransactionController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        // Search TextField
        TextField(
          onChanged: (value) => txController.setSearchQuery(value),
          decoration: InputDecoration(
            hintText: 'Search title, category, or notes...',
            prefixIcon: const Icon(Icons.search, size: 20),
            suffixIcon: Obx(() {
              if (txController.searchQuery.value.isNotEmpty) {
                return IconButton(
                  icon: const Icon(Icons.clear, size: 18),
                  onPressed: () {
                    txController.setSearchQuery('');
                  },
                );
              }
              return const SizedBox.shrink();
            }),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Filter Chips Row
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Obx(() {
            return Row(
              children: [
                // Type Filter Chips
                _buildFilterChip(
                  context: context,
                  label: 'All Types',
                  isSelected: txController.filterType.value == 'all',
                  onSelected: () => txController.setFilterType('all'),
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  context: context,
                  label: 'Income',
                  isSelected: txController.filterType.value == 'income',
                  selectedColor: AppColors.incomeContainerFor(isDark),
                  textColor: AppColors.incomeFor(isDark),
                  onSelected: () => txController.setFilterType('income'),
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  context: context,
                  label: 'Expense',
                  isSelected: txController.filterType.value == 'expense',
                  selectedColor: AppColors.expenseContainerFor(isDark),
                  textColor: AppColors.expenseFor(isDark),
                  onSelected: () => txController.setFilterType('expense'),
                ),
                const SizedBox(width: 12),
                Container(
                  height: 24,
                  width: 1,
                  color: isDark ? AppColors.darkBorder : AppColors.border,
                ),
                const SizedBox(width: 12),
                // Date Range Filter Chips
                _buildFilterChip(
                  context: context,
                  label: 'All Time',
                  isSelected: txController.dateRangeFilter.value == 'all',
                  onSelected: () => txController.setDateRangeFilter('all'),
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  context: context,
                  label: 'Today',
                  isSelected: txController.dateRangeFilter.value == 'today',
                  onSelected: () => txController.setDateRangeFilter('today'),
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  context: context,
                  label: 'This Week',
                  isSelected: txController.dateRangeFilter.value == 'week',
                  onSelected: () => txController.setDateRangeFilter('week'),
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  context: context,
                  label: 'This Month',
                  isSelected: txController.dateRangeFilter.value == 'month',
                  onSelected: () => txController.setDateRangeFilter('month'),
                ),
              ],
            );
          }),
        ),
      ],
    );
  }

  Widget _buildFilterChip({
    required BuildContext context,
    required String label,
    required bool isSelected,
    required VoidCallback onSelected,
    Color? selectedColor,
    Color? textColor,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeBg =
        selectedColor ??
        (isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant);
    final activeText = textColor ?? Theme.of(context).colorScheme.primary;

    return ChoiceChip(
      label: Text(
        label,
        style: AppTypography.labelSmall.copyWith(
          color: isSelected
              ? activeText
              : (isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.textSecondary),
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
      selected: isSelected,
      onSelected: (_) => onSelected(),
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.surface,
      selectedColor: activeBg,
      checkmarkColor: activeText,
      side: BorderSide(
        color: isSelected
            ? (selectedColor ?? Theme.of(context).colorScheme.primary)
            : (isDark ? AppColors.darkBorder : AppColors.border),
      ),
      visualDensity: VisualDensity.compact,
    );
  }
}
