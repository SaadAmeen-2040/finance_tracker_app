import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/enums.dart';
import '../../../data/models/transaction_model.dart';
import '../controllers/transaction_form_controller.dart';

class TransactionFormScreen extends StatefulWidget {
  final bool isEditMode;

  const TransactionFormScreen({super.key, this.isEditMode = false});

  @override
  State<TransactionFormScreen> createState() => _TransactionFormScreenState();
}

class _TransactionFormScreenState extends State<TransactionFormScreen> {
  late final TransactionFormController formController;

  @override
  void initState() {
    super.initState();
    formController = Get.put(TransactionFormController());

    final args = Get.arguments as Map<String, dynamic>?;
    final TransactionModel? transaction =
        args?['transaction'] as TransactionModel?;
    final TransactionType? initialType = args?['type'] as TransactionType?;

    formController.initForm(transaction, initialType: initialType);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditMode ? 'Edit Transaction' : 'Add Transaction'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Type Selector
            Obx(() {
              final type = formController.selectedType.value;
              final selectedTextColor = isDark
                  ? AppColors.darkBackground
                  : Colors.white;

              return Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurface
                      : AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => formController.onTypeChanged(
                          TransactionType.expense,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: type == TransactionType.expense
                                ? AppColors.expenseFor(isDark)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Expense',
                            style: AppTypography.titleMedium.copyWith(
                              color: type == TransactionType.expense
                                  ? selectedTextColor
                                  : (isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () => formController.onTypeChanged(
                          TransactionType.income,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: type == TransactionType.income
                                ? AppColors.incomeFor(isDark)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Income',
                            style: AppTypography.titleMedium.copyWith(
                              color: type == TransactionType.income
                                  ? selectedTextColor
                                  : (isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.textSecondary),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 20),

            // Title Field
            Text('Title *', style: AppTypography.titleMedium),
            const SizedBox(height: 6),
            Obx(
              () => TextField(
                controller: formController.titleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'e.g. Grocery Shopping, Monthly Salary',
                  errorText: formController.titleError.value.isEmpty
                      ? null
                      : formController.titleError.value,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Amount Field
            Text('Amount *', style: AppTypography.titleMedium),
            const SizedBox(height: 6),
            Obx(
              () => TextField(
                controller: formController.amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  hintText: '0.00',
                  prefixText: '₨ ',
                  errorText: formController.amountError.value.isEmpty
                      ? null
                      : formController.amountError.value,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Category Field
            Text('Category *', style: AppTypography.titleMedium),
            const SizedBox(height: 8),
            Obx(() {
              final type = formController.selectedType.value;
              final selectedTextColor = isDark
                  ? AppColors.darkBackground
                  : Colors.white;
              final categories = type == TransactionType.income
                  ? TransactionCategoryExtension.getIncomeCategories()
                  : TransactionCategoryExtension.getExpenseCategories();

              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: categories.map((cat) {
                  final isSelected =
                      formController.selectedCategory.value == cat;
                  return ChoiceChip(
                    avatar: Icon(
                      cat.icon,
                      size: 16,
                      color: isSelected
                          ? selectedTextColor
                          : (isDark
                                ? AppColors.darkTextPrimary
                                : AppColors.textPrimary),
                    ),
                    label: Text(
                      cat.displayName,
                      style: AppTypography.labelSmall.copyWith(
                        color: isSelected
                            ? selectedTextColor
                            : (isDark
                                  ? AppColors.darkTextPrimary
                                  : AppColors.textPrimary),
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: type == TransactionType.income
                        ? AppColors.incomeFor(isDark)
                        : AppColors.expenseFor(isDark),
                    backgroundColor: isDark
                        ? AppColors.darkSurface
                        : AppColors.surface,
                    side: BorderSide(
                      color: isSelected
                          ? Colors.transparent
                          : (isDark ? AppColors.darkBorder : AppColors.border),
                    ),
                    onSelected: (_) => formController.onCategoryChanged(cat),
                  );
                }).toList(),
              );
            }),
            const SizedBox(height: 20),

            // Date Picker Tile
            Text('Date *', style: AppTypography.titleMedium),
            const SizedBox(height: 6),
            Obx(() {
              final date = formController.selectedDate.value;
              return InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: date,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) {
                    formController.onDateChanged(picked);
                  }
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface : AppColors.surface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isDark ? AppColors.darkBorder : AppColors.border,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        DateFormatter.formatDisplay(date),
                        style: AppTypography.bodyLarge.copyWith(
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.textPrimary,
                        ),
                      ),
                      const Icon(Icons.calendar_today_outlined, size: 18),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),

            // Notes Optional Field
            Text('Notes (Optional)', style: AppTypography.titleMedium),
            const SizedBox(height: 6),
            TextField(
              controller: formController.notesController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Add additional details or remarks...',
              ),
            ),
            const SizedBox(height: 32),

            // Submit Button
            Obx(() {
              return ElevatedButton(
                onPressed: formController.isSubmitting.value
                    ? null
                    : () async {
                        final success = await formController.submitForm();
                        if (success) {
                          Get.back();
                          Get.snackbar(
                            'Success',
                            widget.isEditMode
                                ? 'Transaction updated successfully'
                                : 'Transaction added successfully',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: AppColors.incomeFor(isDark),
                            colorText: isDark
                                ? AppColors.darkBackground
                                : Colors.white,
                          );
                        }
                      },
                child: formController.isSubmitting.value
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        widget.isEditMode
                            ? 'Update Transaction'
                            : 'Save Transaction',
                      ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
