import 'package:get/get.dart';
import '../../transactions/controllers/transaction_controller.dart';

class DashboardController extends GetxController {
  final TransactionController transactionController;

  DashboardController({required this.transactionController});

  void refreshData() {
    transactionController.loadTransactions();
  }
}
