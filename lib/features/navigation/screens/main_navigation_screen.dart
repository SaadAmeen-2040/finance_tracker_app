import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../analytics/screens/analytics_screen.dart';
import '../../dashboard/screens/dashboard_screen.dart';
import '../../settings/screens/settings_screen.dart';
import '../../transactions/screens/transaction_history_screen.dart';
import '../controllers/navigation_controller.dart';

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  static const List<Widget> _screens = [
    DashboardScreen(),
    TransactionHistoryScreen(),
    AnalyticsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final navController = Get.find<NavigationController>();

    return Obx(() {
      final idx = navController.currentIndex.value;

      return Scaffold(
        body: IndexedStack(
          index: idx,
          children: _screens,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: idx,
          onTap: (index) => navController.changePage(index),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined),
              activeIcon: Icon(Icons.receipt_long),
              label: 'Transactions',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined),
              activeIcon: Icon(Icons.bar_chart),
              label: 'Analytics',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
        floatingActionButton: idx == 0 || idx == 1
            ? FloatingActionButton(
                onPressed: () {
                  Get.toNamed(AppRoutes.transactionAdd);
                },
                tooltip: 'Add Transaction',
                child: const Icon(Icons.add),
              )
            : null,
      );
    });
  }
}
