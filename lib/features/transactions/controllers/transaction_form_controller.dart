import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/enums.dart';
import '../../../data/models/transaction_model.dart';
import 'transaction_controller.dart';

class TransactionFormController extends GetxController {
  final TransactionController transactionController = Get.find<TransactionController>();

  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final notesController = TextEditingController();

  final Rx<TransactionType> selectedType = TransactionType.expense.obs;
  final Rx<TransactionCategory> selectedCategory = TransactionCategory.food.obs;
  final Rx<DateTime> selectedDate = DateTime.now().obs;

  final RxString titleError = ''.obs;
  final RxString amountError = ''.obs;
  final RxBool isSubmitting = false.obs;

  TransactionModel? existingTransaction;

  void initForm(TransactionModel? transaction, {TransactionType? initialType}) {
    titleError.value = '';
    amountError.value = '';
    isSubmitting.value = false;

    if (transaction != null) {
      existingTransaction = transaction;
      titleController.text = transaction.title;
      amountController.text = transaction.amount.toStringAsFixed(2);
      notesController.text = transaction.notes ?? '';
      selectedType.value = transaction.type;
      selectedCategory.value = transaction.category;
      selectedDate.value = transaction.date;
    } else {
      existingTransaction = null;
      titleController.clear();
      amountController.clear();
      notesController.clear();
      selectedType.value = initialType ?? TransactionType.expense;

      final availableCategories = selectedType.value == TransactionType.income
          ? TransactionCategoryExtension.getIncomeCategories()
          : TransactionCategoryExtension.getExpenseCategories();
      selectedCategory.value = availableCategories.first;
      selectedDate.value = DateTime.now();
    }
  }

  void onTypeChanged(TransactionType type) {
    selectedType.value = type;
    final availableCategories = type == TransactionType.income
        ? TransactionCategoryExtension.getIncomeCategories()
        : TransactionCategoryExtension.getExpenseCategories();

    if (!availableCategories.contains(selectedCategory.value)) {
      selectedCategory.value = availableCategories.first;
    }
  }

  void onCategoryChanged(TransactionCategory category) {
    selectedCategory.value = category;
  }

  void onDateChanged(DateTime date) {
    selectedDate.value = date;
  }

  bool validate() {
    bool isValid = true;
    titleError.value = '';
    amountError.value = '';

    if (titleController.text.trim().isEmpty) {
      titleError.value = 'Please enter a title';
      isValid = false;
    }

    final amountText = amountController.text.trim();
    if (amountText.isEmpty) {
      amountError.value = 'Please enter an amount';
      isValid = false;
    } else {
      final parsedAmount = double.tryParse(amountText);
      if (parsedAmount == null || parsedAmount <= 0) {
        amountError.value = 'Please enter a valid amount greater than 0';
        isValid = false;
      }
    }

    return isValid;
  }

  Future<bool> submitForm() async {
    if (!validate()) return false;

    isSubmitting.value = true;
    final amount = double.parse(amountController.text.trim());
    final now = DateTime.now();

    try {
      if (existingTransaction != null) {
        final updated = existingTransaction!.copyWith(
          title: titleController.text.trim(),
          amount: amount,
          category: selectedCategory.value,
          type: selectedType.value,
          date: selectedDate.value,
          notes: notesController.text.trim().isEmpty ? null : notesController.text.trim(),
          updatedAt: now,
        );
        return await transactionController.updateTransaction(updated);
      } else {
        final newTransaction = TransactionModel(
          id: const Uuid().v4(),
          title: titleController.text.trim(),
          amount: amount,
          category: selectedCategory.value,
          type: selectedType.value,
          date: selectedDate.value,
          notes: notesController.text.trim().isEmpty ? null : notesController.text.trim(),
          createdAt: now,
          updatedAt: now,
        );
        return await transactionController.addTransaction(newTransaction);
      }
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    amountController.dispose();
    notesController.dispose();
    super.onClose();
  }
}
