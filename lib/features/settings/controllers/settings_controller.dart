import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/repositories/settings_repository.dart';

class SettingsController extends GetxController {
  final SettingsRepository settingsRepository;

  SettingsController({required this.settingsRepository});

  final RxString currencySymbol = AppConstants.defaultCurrencySymbol.obs;
  final RxString themeModeString = 'system'.obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  Future<void> loadSettings() async {
    currencySymbol.value = await settingsRepository.getCurrencySymbol();
    themeModeString.value = await settingsRepository.getThemeMode();
  }

  Future<void> updateCurrency(String symbol) async {
    currencySymbol.value = symbol;
    await settingsRepository.setCurrencySymbol(symbol);
  }

  Future<void> updateThemeMode(String mode) async {
    themeModeString.value = mode;
    await settingsRepository.setThemeMode(mode);

    ThemeMode themeMode;
    switch (mode) {
      case 'light':
        themeMode = ThemeMode.light;
        break;
      case 'dark':
        themeMode = ThemeMode.dark;
        break;
      default:
        themeMode = ThemeMode.system;
    }
    Get.changeThemeMode(themeMode);
  }

  ThemeMode get currentThemeMode {
    switch (themeModeString.value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}
