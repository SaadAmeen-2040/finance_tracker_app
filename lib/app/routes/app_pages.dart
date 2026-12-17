import 'package:get/get.dart';
import '../../features/navigation/screens/main_navigation_screen.dart';
import '../../features/transactions/screens/transaction_form_screen.dart';
import '../../features/transactions/screens/transaction_details_screen.dart';
import 'app_routes.dart';

abstract class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.mainNav,
      page: () => const MainNavigationScreen(),
    ),
    GetPage(
      name: AppRoutes.transactionAdd,
      page: () => const TransactionFormScreen(isEditMode: false),
    ),
    GetPage(
      name: AppRoutes.transactionEdit,
      page: () => const TransactionFormScreen(isEditMode: true),
    ),
    GetPage(
      name: AppRoutes.transactionDetails,
      page: () => const TransactionDetailsScreen(),
    ),
  ];
}
