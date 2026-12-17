import 'package:get/get.dart';
import '../../data/datasources/local/database_helper.dart';
import '../../data/datasources/local/shared_prefs_helper.dart';
import '../../data/repositories/settings_repository.dart';
import '../../data/repositories/transaction_repository.dart';
import '../../features/analytics/controllers/analytics_controller.dart';
import '../../features/dashboard/controllers/dashboard_controller.dart';
import '../../features/navigation/controllers/navigation_controller.dart';
import '../../features/settings/controllers/settings_controller.dart';
import '../../features/transactions/controllers/transaction_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Local Data Sources
    Get.lazyPut<DatabaseHelper>(() => DatabaseHelper.instance, fenix: true);
    Get.lazyPut<SharedPrefsHelper>(() => SharedPrefsHelper(), fenix: true);

    // Repositories
    Get.lazyPut<TransactionRepository>(
      () => TransactionRepository(databaseHelper: Get.find<DatabaseHelper>()),
      fenix: true,
    );
    Get.lazyPut<SettingsRepository>(
      () => SettingsRepository(sharedPrefsHelper: Get.find<SharedPrefsHelper>()),
      fenix: true,
    );

    // Controllers
    Get.lazyPut<SettingsController>(
      () => SettingsController(settingsRepository: Get.find<SettingsRepository>()),
      fenix: true,
    );
    Get.lazyPut<NavigationController>(() => NavigationController(), fenix: true);
    Get.lazyPut<TransactionController>(
      () => TransactionController(repository: Get.find<TransactionRepository>()),
      fenix: true,
    );
    Get.lazyPut<DashboardController>(
      () => DashboardController(transactionController: Get.find<TransactionController>()),
      fenix: true,
    );
    Get.lazyPut<AnalyticsController>(
      () => AnalyticsController(transactionController: Get.find<TransactionController>()),
      fenix: true,
    );
  }
}
