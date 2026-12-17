import 'package:material_ui/material_ui.dart';

enum TransactionType {
  income,
  expense,
}

extension TransactionTypeExtension on TransactionType {
  String get value {
    switch (this) {
      case TransactionType.income:
        return 'income';
      case TransactionType.expense:
        return 'expense';
    }
  }

  String get displayName {
    switch (this) {
      case TransactionType.income:
        return 'Income';
      case TransactionType.expense:
        return 'Expense';
    }
  }

  static TransactionType fromString(String value) {
    return TransactionType.values.firstWhere(
      (e) => e.value.toLowerCase() == value.toLowerCase(),
      orElse: () => TransactionType.expense,
    );
  }
}

enum TransactionCategory {
  // Income
  salary,
  freelance,
  business,
  investment,
  gift,

  // Expense
  food,
  shopping,
  transportation,
  bills,
  healthcare,
  education,
  entertainment,
  rent,
  travel,

  // Shared
  other,
}

extension TransactionCategoryExtension on TransactionCategory {
  String get value => name;

  String get displayName {
    switch (this) {
      case TransactionCategory.salary:
        return 'Salary';
      case TransactionCategory.freelance:
        return 'Freelance';
      case TransactionCategory.business:
        return 'Business';
      case TransactionCategory.investment:
        return 'Investment';
      case TransactionCategory.gift:
        return 'Gift';
      case TransactionCategory.food:
        return 'Food & Dining';
      case TransactionCategory.shopping:
        return 'Shopping';
      case TransactionCategory.transportation:
        return 'Transportation';
      case TransactionCategory.bills:
        return 'Bills & Utilities';
      case TransactionCategory.healthcare:
        return 'Healthcare';
      case TransactionCategory.education:
        return 'Education';
      case TransactionCategory.entertainment:
        return 'Entertainment';
      case TransactionCategory.rent:
        return 'Rent';
      case TransactionCategory.travel:
        return 'Travel';
      case TransactionCategory.other:
        return 'Other';
    }
  }

  IconData get icon {
    switch (this) {
      case TransactionCategory.salary:
        return Icons.work_outline;
      case TransactionCategory.freelance:
        return Icons.laptop_mac_outlined;
      case TransactionCategory.business:
        return Icons.storefront_outlined;
      case TransactionCategory.investment:
        return Icons.trending_up;
      case TransactionCategory.gift:
        return Icons.card_giftcard_outlined;
      case TransactionCategory.food:
        return Icons.restaurant_outlined;
      case TransactionCategory.shopping:
        return Icons.shopping_bag_outlined;
      case TransactionCategory.transportation:
        return Icons.directions_car_outlined;
      case TransactionCategory.bills:
        return Icons.receipt_long_outlined;
      case TransactionCategory.healthcare:
        return Icons.medical_services_outlined;
      case TransactionCategory.education:
        return Icons.school_outlined;
      case TransactionCategory.entertainment:
        return Icons.movie_outlined;
      case TransactionCategory.rent:
        return Icons.home_outlined;
      case TransactionCategory.travel:
        return Icons.flight_outlined;
      case TransactionCategory.other:
        return Icons.category_outlined;
    }
  }

  static TransactionCategory fromString(String value) {
    return TransactionCategory.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase(),
      orElse: () => TransactionCategory.other,
    );
  }

  static List<TransactionCategory> getIncomeCategories() {
    return [
      TransactionCategory.salary,
      TransactionCategory.freelance,
      TransactionCategory.business,
      TransactionCategory.investment,
      TransactionCategory.gift,
      TransactionCategory.other,
    ];
  }

  static List<TransactionCategory> getExpenseCategories() {
    return [
      TransactionCategory.food,
      TransactionCategory.shopping,
      TransactionCategory.transportation,
      TransactionCategory.bills,
      TransactionCategory.healthcare,
      TransactionCategory.education,
      TransactionCategory.entertainment,
      TransactionCategory.rent,
      TransactionCategory.travel,
      TransactionCategory.other,
    ];
  }
}
