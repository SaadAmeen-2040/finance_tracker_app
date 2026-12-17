import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/currency_constants.dart';
import '../../transactions/controllers/transaction_controller.dart';
import '../controllers/settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsController = Get.find<SettingsController>();
    final txController = Get.find<TransactionController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        children: [
          // Section: General
          _buildSectionHeader(context, 'General Settings'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.border,
              ),
            ),
            child: Column(
              children: [
                // Currency Selector Tile
                Obx(() {
                  final currentSymbol = settingsController.currencySymbol.value;
                  final selectedOpt = CurrencyConstants.options.firstWhere(
                    (o) => o.symbol == currentSymbol,
                    orElse: () => CurrencyConstants.options.first,
                  );

                  return Material(
                    color: Colors.transparent,
                    child: ListTile(
                      leading: Icon(
                        Icons.monetization_on_outlined,
                        color: isDark
                            ? AppColors.darkPrimary
                            : AppColors.primary,
                      ),
                      title: const Text('Primary Currency'),
                      subtitle: Text(
                        '${selectedOpt.name} (${selectedOpt.symbol})',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        _showCurrencySelectionDialog(
                          context,
                          settingsController,
                        );
                      },
                    ),
                  );
                }),
                Divider(
                  height: 1,
                  color: isDark ? AppColors.darkBorder : AppColors.divider,
                ),
                // Theme Selection Tile
                Obx(() {
                  final themeStr = settingsController.themeModeString.value;
                  String displayTheme;
                  switch (themeStr) {
                    case 'light':
                      displayTheme = 'Light Mode';
                      break;
                    case 'dark':
                      displayTheme = 'Dark Mode';
                      break;
                    default:
                      displayTheme = 'System Default';
                  }

                  return Material(
                    color: Colors.transparent,
                    child: ListTile(
                      leading: Icon(
                        Icons.palette_outlined,
                        color: isDark
                            ? AppColors.darkPrimary
                            : AppColors.primary,
                      ),
                      title: const Text('Appearance / Theme'),
                      subtitle: Text(displayTheme),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        _showThemeSelectionDialog(context, settingsController);
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Section: Data Management
          _buildSectionHeader(context, 'Data Management'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.border,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: ListTile(
                leading: Icon(
                  Icons.delete_forever_outlined,
                  color: AppColors.expenseFor(isDark),
                ),
                title: Text(
                  'Clear All Data',
                  style: TextStyle(
                    color: AppColors.expenseFor(isDark),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: const Text(
                  'Delete all transaction history permanently',
                ),
                onTap: () {
                  _showClearDataConfirmationDialog(context, txController);
                },
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Section: About
          _buildSectionHeader(context, 'About Application'),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.border,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color:
                            (isDark ? AppColors.darkPrimary : AppColors.primary)
                                .withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.account_balance_wallet_outlined,
                        color: isDark
                            ? AppColors.darkPrimary
                            : AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppConstants.appName,
                          style: AppTypography.titleMedium.copyWith(
                            color: isDark
                                ? AppColors.darkTextPrimary
                                : AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          'Version ${AppConstants.appVersion}',
                          style: AppTypography.bodyMedium.copyWith(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Pocket Finance is a professional offline personal finance management tool built with Flutter, GetX, sqflite, and Material 3 design.',
                  style: AppTypography.bodyMedium.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      title,
      style: AppTypography.labelSmall.copyWith(
        fontWeight: FontWeight.w700,
        color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
      ),
    );
  }

  void _showCurrencySelectionDialog(
    BuildContext context,
    SettingsController controller,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Select Primary Currency'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: CurrencyConstants.options.length,
            itemBuilder: (context, index) {
              final opt = CurrencyConstants.options[index];
              return RadioListTile<String>(
                title: Text('${opt.name} (${opt.symbol})'),
                subtitle: Text(opt.code),
                value: opt.symbol,
                groupValue: controller.currencySymbol.value,
                onChanged: (val) {
                  if (val != null) {
                    controller.updateCurrency(val);
                    Navigator.of(ctx).pop();
                  }
                },
              );
            },
          ),
        ),
      ),
    );
  }

  void _showThemeSelectionDialog(
    BuildContext context,
    SettingsController controller,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Select Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('System Default'),
              value: 'system',
              groupValue: controller.themeModeString.value,
              onChanged: (val) {
                if (val != null) {
                  controller.updateThemeMode(val);
                  Navigator.of(ctx).pop();
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('Light Mode'),
              value: 'light',
              groupValue: controller.themeModeString.value,
              onChanged: (val) {
                if (val != null) {
                  controller.updateThemeMode(val);
                  Navigator.of(ctx).pop();
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('Dark Mode'),
              value: 'dark',
              groupValue: controller.themeModeString.value,
              onChanged: (val) {
                if (val != null) {
                  controller.updateThemeMode(val);
                  Navigator.of(ctx).pop();
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showClearDataConfirmationDialog(
    BuildContext context,
    TransactionController txController,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear All Data?'),
        content: const Text(
          'This action will permanently delete all recorded transactions from local storage. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.expenseFor(isDark),
              foregroundColor: isDark ? AppColors.darkBackground : Colors.white,
            ),
            onPressed: () async {
              Navigator.of(ctx).pop();
              final success = await txController.clearAllData();
              if (success) {
                Get.snackbar(
                  'Cleared',
                  'All data cleared successfully',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: AppColors.expenseFor(isDark),
                  colorText: isDark ? AppColors.darkBackground : Colors.white,
                );
              }
            },
            child: const Text('Clear All Data'),
          ),
        ],
      ),
    );
  }
}
