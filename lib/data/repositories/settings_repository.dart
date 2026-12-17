import '../datasources/local/shared_prefs_helper.dart';

class SettingsRepository {
  final SharedPrefsHelper sharedPrefsHelper;

  SettingsRepository({required this.sharedPrefsHelper});

  Future<String> getCurrencySymbol() {
    return sharedPrefsHelper.getCurrencySymbol();
  }

  Future<bool> setCurrencySymbol(String symbol) {
    return sharedPrefsHelper.setCurrencySymbol(symbol);
  }

  Future<String> getThemeMode() {
    return sharedPrefsHelper.getThemeMode();
  }

  Future<bool> setThemeMode(String themeMode) {
    return sharedPrefsHelper.setThemeMode(themeMode);
  }
}
