import 'package:get/get.dart';
import '../../../data/models/enums.dart';
import '../../../data/models/transaction_model.dart';
import '../../transactions/controllers/transaction_controller.dart';

class CategorySpending {
  final TransactionCategory category;
  final double amount;
  final double percentage;

  CategorySpending({
    required this.category,
    required this.amount,
    required this.percentage,
  });
}

class MonthlyComparisonData {
  final DateTime month;
  final double income;
  final double expense;

  MonthlyComparisonData({
    required this.month,
    required this.income,
    required this.expense,
  });
}

class DailySpendingPoint {
  final int day;
  final double amount;

  DailySpendingPoint({required this.day, required this.amount});
}

class AnalyticsController extends GetxController {
  final TransactionController transactionController;

  AnalyticsController({required this.transactionController});

  final Rx<DateTime> selectedMonth = DateTime.now().obs;

  void setSelectedMonth(DateTime date) {
    selectedMonth.value = date;
  }

  // Filtered transactions for the selected month
  List<TransactionModel> get currentMonthTransactions {
    final year = selectedMonth.value.year;
    final month = selectedMonth.value.month;
    return transactionController.transactions.where((t) {
      return t.date.year == year && t.date.month == month;
    }).toList();
  }

  double get monthlyIncome {
    return currentMonthTransactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get monthlyExpense {
    return currentMonthTransactions
        .where((t) => t.isExpense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double get monthlyNetSavings {
    return monthlyIncome - monthlyExpense;
  }

  List<CategorySpending> get categorySpendings {
    final expenses = currentMonthTransactions.where((t) => t.isExpense).toList();
    final totalExp = monthlyExpense;

    if (totalExp == 0) return [];

    final Map<TransactionCategory, double> totals = {};
    for (final t in expenses) {
      totals[t.category] = (totals[t.category] ?? 0.0) + t.amount;
    }

    final list = totals.entries.map((entry) {
      final pct = (entry.value / totalExp) * 100;
      return CategorySpending(
        category: entry.key,
        amount: entry.value,
        percentage: pct,
      );
    }).toList();

    list.sort((a, b) => b.amount.compareTo(a.amount));
    return list;
  }

  CategorySpending? get topExpenseCategory {
    final spendings = categorySpendings;
    if (spendings.isEmpty) return null;
    return spendings.first;
  }

  double get averageDailySpending {
    final now = DateTime.now();
    final daysInMonth = DateTime(selectedMonth.value.year, selectedMonth.value.month + 1, 0).day;
    int effectiveDays;

    if (selectedMonth.value.year == now.year && selectedMonth.value.month == now.month) {
      effectiveDays = now.day;
    } else {
      effectiveDays = daysInMonth;
    }

    if (effectiveDays <= 0) return 0.0;
    return monthlyExpense / effectiveDays;
  }

  // Last 6 months bar chart comparison data
  List<MonthlyComparisonData> get lastSixMonthsData {
    final List<MonthlyComparisonData> list = [];
    final now = selectedMonth.value;

    for (int i = 5; i >= 0; i--) {
      final targetMonth = DateTime(now.year, now.month - i, 1);
      final monthTx = transactionController.transactions.where((t) {
        return t.date.year == targetMonth.year && t.date.month == targetMonth.month;
      }).toList();

      final inc = monthTx.where((t) => t.isIncome).fold(0.0, (s, t) => s + t.amount);
      final exp = monthTx.where((t) => t.isExpense).fold(0.0, (s, t) => s + t.amount);

      list.add(MonthlyComparisonData(
        month: targetMonth,
        income: inc,
        expense: exp,
      ));
    }
    return list;
  }

  // Spending trend points by day for the selected month
  List<DailySpendingPoint> get dailySpendingTrend {
    final daysInMonth = DateTime(selectedMonth.value.year, selectedMonth.value.month + 1, 0).day;
    final Map<int, double> map = {};

    for (int i = 1; i <= daysInMonth; i++) {
      map[i] = 0.0;
    }

    for (final t in currentMonthTransactions.where((t) => t.isExpense)) {
      map[t.date.day] = (map[t.date.day] ?? 0.0) + t.amount;
    }

    return map.entries
        .map((e) => DailySpendingPoint(day: e.key, amount: e.value))
        .toList()
      ..sort((a, b) => a.day.compareTo(b.day));
  }
}
