import 'package:get/get.dart';
import '../../../data/models/enums.dart';
import '../../../data/models/transaction_model.dart';
import '../../../data/repositories/transaction_repository.dart';

class TransactionController extends GetxController {
  final TransactionRepository repository;

  TransactionController({required this.repository});

  final RxList<TransactionModel> transactions = <TransactionModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  final Rx<DateTime> selectedMonth = DateTime.now().obs;

  // Filter & Search states
  final RxString searchQuery = ''.obs;
  final RxString filterType = 'all'.obs; // 'all', 'income', 'expense'
  final RxString filterCategory = 'all'.obs;
  final RxString dateRangeFilter = 'all'.obs; // 'all', 'today', 'week', 'month', 'custom'
  final Rxn<DateTime> customStartDate = Rxn<DateTime>();
  final Rxn<DateTime> customEndDate = Rxn<DateTime>();

  @override
  void onInit() {
    super.onInit();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final list = await repository.getAllTransactions();
      transactions.assignAll(list);
    } catch (e) {
      errorMessage.value = 'Failed to load transactions: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> addTransaction(TransactionModel transaction) async {
    try {
      await repository.addTransaction(transaction);
      await loadTransactions();
      return true;
    } catch (e) {
      errorMessage.value = 'Failed to add transaction: ${e.toString()}';
      return false;
    }
  }

  Future<bool> updateTransaction(TransactionModel transaction) async {
    try {
      await repository.updateTransaction(transaction);
      await loadTransactions();
      return true;
    } catch (e) {
      errorMessage.value = 'Failed to update transaction: ${e.toString()}';
      return false;
    }
  }

  Future<bool> deleteTransaction(String id) async {
    try {
      await repository.deleteTransaction(id);
      await loadTransactions();
      return true;
    } catch (e) {
      errorMessage.value = 'Failed to delete transaction: ${e.toString()}';
      return false;
    }
  }

  Future<bool> clearAllData() async {
    try {
      await repository.clearAllTransactions();
      transactions.clear();
      return true;
    } catch (e) {
      errorMessage.value = 'Failed to clear data: ${e.toString()}';
      return false;
    }
  }

  // Financial Calculations

  double get totalIncome {
    return transactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get totalExpense {
    return transactions
        .where((t) => t.isExpense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get totalBalance {
    return totalIncome - totalExpense;
  }

  List<TransactionModel> get selectedMonthTransactions {
    final year = selectedMonth.value.year;
    final month = selectedMonth.value.month;
    return transactions.where((t) {
      return t.date.year == year && t.date.month == month;
    }).toList();
  }

  double get monthlyIncome {
    return selectedMonthTransactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get monthlyExpense {
    return selectedMonthTransactions
        .where((t) => t.isExpense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get monthlyNetCashFlow {
    return monthlyIncome - monthlyExpense;
  }

  List<TransactionModel> get recentTransactions {
    final sorted = List<TransactionModel>.from(transactions)
      ..sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(5).toList();
  }

  // Filtered transactions for Transaction History screen
  List<TransactionModel> get filteredTransactions {
    return transactions.where((t) {
      // Search
      if (searchQuery.isNotEmpty) {
        final query = searchQuery.value.toLowerCase();
        final matchesTitle = t.title.toLowerCase().contains(query);
        final matchesCategory = t.category.displayName.toLowerCase().contains(query);
        final matchesNotes = t.notes?.toLowerCase().contains(query) ?? false;
        if (!matchesTitle && !matchesCategory && !matchesNotes) {
          return false;
        }
      }

      // Type filter
      if (filterType.value != 'all') {
        if (filterType.value == 'income' && !t.isIncome) return false;
        if (filterType.value == 'expense' && !t.isExpense) return false;
      }

      // Category filter
      if (filterCategory.value != 'all') {
        if (t.category.name != filterCategory.value) return false;
      }

      // Date range filter
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final tDate = DateTime(t.date.year, t.date.month, t.date.day);

      if (dateRangeFilter.value == 'today') {
        if (tDate != today) return false;
      } else if (dateRangeFilter.value == 'week') {
        final startOfWeek = today.subtract(Duration(days: today.weekday - 1));
        if (tDate.isBefore(startOfWeek)) return false;
      } else if (dateRangeFilter.value == 'month') {
        if (t.date.year != now.year || t.date.month != now.month) return false;
      } else if (dateRangeFilter.value == 'custom') {
        if (customStartDate.value != null && tDate.isBefore(customStartDate.value!)) {
          return false;
        }
        if (customEndDate.value != null && tDate.isAfter(customEndDate.value!)) {
          return false;
        }
      }

      return true;
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  void setSelectedMonth(DateTime date) {
    selectedMonth.value = date;
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
  }

  void setFilterType(String type) {
    filterType.value = type;
  }

  void setFilterCategory(String category) {
    filterCategory.value = category;
  }

  void setDateRangeFilter(String filter, {DateTime? customStart, DateTime? customEnd}) {
    dateRangeFilter.value = filter;
    if (filter == 'custom') {
      customStartDate.value = customStart;
      customEndDate.value = customEnd;
    }
  }

  void resetFilters() {
    searchQuery.value = '';
    filterType.value = 'all';
    filterCategory.value = 'all';
    dateRangeFilter.value = 'all';
    customStartDate.value = null;
    customEndDate.value = null;
  }
}
