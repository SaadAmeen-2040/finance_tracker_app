import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';

class SharedPrefsHelper {
  Future<String> getCurrencySymbol() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.prefCurrencyKey) ?? AppConstants.defaultCurrencySymbol;
  }

  Future<bool> setCurrencySymbol(String symbol) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setString(AppConstants.prefCurrencyKey, symbol);
  }

  Future<String> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.prefThemeModeKey) ?? 'system';
  }

  Future<bool> setThemeMode(String themeMode) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setString(AppConstants.prefThemeModeKey, themeMode);
  }
}
