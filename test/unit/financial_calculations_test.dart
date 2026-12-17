import 'package:flutter_test/flutter_test.dart';
import 'package:finance_tracker_app/data/models/enums.dart';
import 'package:finance_tracker_app/data/models/transaction_model.dart';
import 'package:finance_tracker_app/core/utils/currency_formatter.dart';
import 'package:finance_tracker_app/core/utils/date_formatter.dart';

void main() {
  group('TransactionModel Tests', () {
    test('TransactionModel should correctly serialize toMap and deserialize fromMap', () {
      final now = DateTime(2025, 3, 10, 14, 30);
      final model = TransactionModel(
        id: 'tx-123',
        title: 'Freelance Project',
        amount: 50000.0,
        category: TransactionCategory.freelance,
        type: TransactionType.income,
        date: now,
        notes: 'Website design completion',
        createdAt: now,
        updatedAt: now,
      );

      final map = model.toMap();
      expect(map['id'], 'tx-123');
      expect(map['title'], 'Freelance Project');
      expect(map['amount'], 50000.0);
      expect(map['category'], 'freelance');
      expect(map['type'], 'income');

      final deserialized = TransactionModel.fromMap(map);
      expect(deserialized.id, model.id);
      expect(deserialized.title, model.title);
      expect(deserialized.amount, model.amount);
      expect(deserialized.category, model.category);
      expect(deserialized.type, model.type);
    });

    test('copyWith should update specified fields', () {
      final now = DateTime.now();
      final model = TransactionModel(
        id: 'tx-1',
        title: 'Original Title',
        amount: 100.0,
        category: TransactionCategory.food,
        type: TransactionType.expense,
        date: now,
        createdAt: now,
        updatedAt: now,
      );

      final updated = model.copyWith(title: 'Updated Title', amount: 150.0);
      expect(updated.title, 'Updated Title');
      expect(updated.amount, 150.0);
      expect(updated.id, 'tx-1');
      expect(updated.category, TransactionCategory.food);
    });
  });

  group('Financial Calculations & Formatters Tests', () {
    test('CurrencyFormatter formats PKR correctly', () {
      expect(CurrencyFormatter.format(1500.50, symbol: '₨'), '₨1,500.50');
      expect(CurrencyFormatter.format(-450.00, symbol: '₨'), '-₨450.00');
      expect(CurrencyFormatter.format(0.00, symbol: '₨'), '₨0.00');
    });

    test('DateFormatter returns formatted strings', () {
      final date = DateTime(2025, 5, 20);
      expect(DateFormatter.formatDisplay(date), 'May 20, 2025');
      expect(DateFormatter.formatShort(date), 'May 20');
      expect(DateFormatter.formatMonthYear(date), 'May 2025');
    });
  });
}
