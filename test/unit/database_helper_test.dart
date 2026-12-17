import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:finance_tracker_app/data/datasources/local/database_helper.dart';
import 'package:finance_tracker_app/data/models/enums.dart';
import 'package:finance_tracker_app/data/models/transaction_model.dart';

void main() {
  late Database db;
  late DatabaseHelper dbHelper;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    db = await databaseFactory.openDatabase(inMemoryDatabasePath);
    await db.execute('''
      CREATE TABLE transactions (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        type TEXT NOT NULL,
        date TEXT NOT NULL,
        notes TEXT,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');
    dbHelper = DatabaseHelper.forTest(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('Database CRUD Operations', () async {
    final now = DateTime.now();
    final tx1 = TransactionModel(
      id: 'tx-db-1',
      title: 'Salary Deposit',
      amount: 150000.0,
      category: TransactionCategory.salary,
      type: TransactionType.income,
      date: now,
      createdAt: now,
      updatedAt: now,
    );

    // Insert
    final insertResult = await dbHelper.insertTransaction(tx1);
    expect(insertResult, greaterThan(0));

    // Read All
    final list = await dbHelper.getAllTransactions();
    expect(list.length, 1);
    expect(list.first.title, 'Salary Deposit');
    expect(list.first.amount, 150000.0);

    // Read By ID
    final fetched = await dbHelper.getTransactionById('tx-db-1');
    expect(fetched, isNotNull);
    expect(fetched!.category, TransactionCategory.salary);

    // Update
    final updatedTx = tx1.copyWith(amount: 160000.0, title: 'Updated Salary Deposit');
    await dbHelper.updateTransaction(updatedTx);
    final fetchedUpdated = await dbHelper.getTransactionById('tx-db-1');
    expect(fetchedUpdated!.amount, 160000.0);
    expect(fetchedUpdated.title, 'Updated Salary Deposit');

    // Delete
    await dbHelper.deleteTransaction('tx-db-1');
    final afterDelete = await dbHelper.getAllTransactions();
    expect(afterDelete.isEmpty, true);
  });
}
