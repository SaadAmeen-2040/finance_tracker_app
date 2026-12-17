import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../data/models/transaction_model.dart';
import '../controllers/transaction_controller.dart';
import '../widgets/transaction_filter_bar.dart';
import '../widgets/transaction_tile.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final txController = Get.find<TransactionController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add Transaction',
            onPressed: () {
              Get.toNamed(AppRoutes.transactionAdd);
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await txController.loadTransactions();
        },
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: TransactionFilterBar(),
            ),
            Expanded(
              child: Obx(() {
                if (txController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                final list = txController.filteredTransactions;

                if (list.isEmpty) {
                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.5,
                      alignment: Alignment.center,
                      child: EmptyState(
                        icon: Icons.search_off_outlined,
                        title: 'No Transactions Found',
                        message: txController.searchQuery.isNotEmpty || txController.filterType.value != 'all' || txController.dateRangeFilter.value != 'all'
                            ? 'Try clearing search or filters.'
                            : 'Add your first transaction to get started.',
                        actionLabel: 'Add Transaction',
                        onAction: () => Get.toNamed(AppRoutes.transactionAdd),
                      ),
                    ),
                  );
                }

                // Group transactions by date
                final Map<String, List<TransactionModel>> grouped = {};
                for (final tx in list) {
                  final header = DateFormatter.formatDayHeader(tx.date);
                  if (!grouped.containsKey(header)) {
                    grouped[header] = [];
                  }
                  grouped[header]!.add(tx);
                }

                final headers = grouped.keys.toList();

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: headers.length,
                  itemBuilder: (context, index) {
                    final header = headers[index];
                    final groupItems = grouped[header]!;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 12, bottom: 8, left: 4),
                          child: Text(
                            header,
                            style: AppTypography.labelSmall.copyWith(
                              fontWeight: FontWeight.w700,
                              color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.darkSurface : AppColors.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isDark ? AppColors.darkBorder : AppColors.border,
                            ),
                          ),
                          child: ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: groupItems.length,
                            separatorBuilder: (context, i) => Divider(
                              height: 1,
                              color: isDark ? AppColors.darkBorder : AppColors.divider,
                              indent: 12,
                              endIndent: 12,
                            ),
                            itemBuilder: (context, i) {
                              return TransactionTile(transaction: groupItems[i]);
                            },
                          ),
                        ),
                      ],
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
