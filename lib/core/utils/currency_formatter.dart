import 'package:intl/intl.dart';

abstract class CurrencyFormatter {
  static String format(double amount, {String symbol = '₨'}) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    final formattedAmount = formatter.format(amount.abs());

    if (amount < 0) {
      return '-$symbol$formattedAmount';
    }
    return '$symbol$formattedAmount';
  }

  static String formatCompact(double amount, {String symbol = '₨'}) {
    if (amount.abs() >= 1000000) {
      return '$symbol${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount.abs() >= 1000) {
      return '$symbol${(amount / 1000).toStringAsFixed(1)}k';
    }
    return format(amount, symbol: symbol);
  }
}
