import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'app/bindings/initial_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';
import 'app/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'features/settings/controllers/settings_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PocketFinanceApp());
}

class PocketFinanceApp extends StatelessWidget {
  const PocketFinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.mainNav,
      getPages: AppPages.pages,
      builder: (context, child) {
        // Apply theme mode once SettingsController is initialized
        if (Get.isRegistered<SettingsController>()) {
          final settingsController = Get.find<SettingsController>();
          return Obx(() {
            final themeMode = settingsController.currentThemeMode;
            return Theme(
              data: themeMode == ThemeMode.dark
                  ? AppTheme.darkTheme
                  : (themeMode == ThemeMode.light
                      ? AppTheme.lightTheme
                      : Theme.of(context)),
              child: child ?? const SizedBox.shrink(),
            );
          });
        }
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
