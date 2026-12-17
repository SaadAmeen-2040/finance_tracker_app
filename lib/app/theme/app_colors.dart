import 'package:material_ui/material_ui.dart';

abstract class AppColors {
  // Light Palette
  static const Color primary = Color(0xFF355B4A);
  static const Color primaryDark = Color(0xFF244234);
  static const Color secondary = Color(0xFF5D7A6C);
  static const Color background = Color(0xFFF7F8F6);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFEEF1EE);

  static const Color textPrimary = Color(0xFF202823);
  static const Color textSecondary = Color(0xFF7B847D);
  static const Color textMuted = Color(0xFFA2AAA4);

  static const Color income = Color(0xFF36835D);
  static const Color incomeLight = Color(0xFFEAF5EF);

  static const Color expense = Color(0xFFD76C5B);
  static const Color expenseLight = Color(0xFFFDF0EE);

  static const Color border = Color(0xFFE8ECE8);
  static const Color divider = Color(0xFFE8ECE8);

  // Dark Palette
  static const Color darkBackground = Color(0xFF141916);
  static const Color darkSurface = Color(0xFF1D2420);
  static const Color darkSurfaceVariant = Color(0xFF29342D);
  static const Color darkPrimary = Color(0xFF86D3AD);
  static const Color darkIncome = darkPrimary;
  static const Color darkIncomeContainer = Color(0xFF24382D);
  static const Color darkExpense = Color(0xFFFF9283);
  static const Color darkExpenseContainer = Color(0xFF3A2927);
  static const Color darkSecondary = Color(0xFFA8B9AE);
  static const Color darkTextPrimary = Color(0xFFEBF0EC);
  static const Color darkTextSecondary = Color(0xFFA0A9A3);
  static const Color darkBorder = Color(0xFF2D3832);

  static Color incomeFor(bool isDark) => isDark ? darkIncome : income;
  static Color expenseFor(bool isDark) => isDark ? darkExpense : expense;
  static Color incomeContainerFor(bool isDark) =>
      isDark ? darkIncomeContainer : incomeLight;
  static Color expenseContainerFor(bool isDark) =>
      isDark ? darkExpenseContainer : expenseLight;
}
