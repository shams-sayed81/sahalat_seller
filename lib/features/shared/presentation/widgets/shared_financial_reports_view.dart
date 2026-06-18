import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_financial_cubit.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_financial_state.dart';
import 'shared_financial_charts.dart';

class SharedFinancialReportsView extends StatelessWidget {
  final String subtitle;
  const SharedFinancialReportsView({
    super.key,
    this.subtitle = 'رؤى شاملة حول أداء متجرك',
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SharedFinancialCubit, SharedFinancialState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: AppLoader());
        }

        return Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Header + Duration Selector ──
                LayoutBuilder(builder: (ctx, cons) {
                  final isMobile = cons.maxWidth < 550;
                  if (isMobile) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'التقارير المالية',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, fontFamily: 'Cairo'),
                        ),
                        AppSpacing.v4,
                        Text(
                          subtitle,
                          style: TextStyle(color: Colors.grey[600], fontSize: 13, fontFamily: 'Cairo'),
                        ),
                        AppSpacing.v12,
                        _buildDurationDropdown(context, state.selectedDuration),
                      ],
                    );
                  }
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'التقارير المالية والتحليلات',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, fontFamily: 'Cairo'),
                            ),
                            AppSpacing.v4,
                            Text(
                              subtitle,
                              style: TextStyle(color: Colors.grey[600], fontSize: 14, fontFamily: 'Cairo'),
                            ),
                          ],
                        ),
                      ),
                      AppSpacing.h12,
                      _buildDurationDropdown(context, state.selectedDuration),
                    ],
                  );
                }),
                AppSpacing.v24,

                // ── 3 Stats Cards ──
                _buildStatsRow(state),
                AppSpacing.v24,

                // ── Scrollable Tab Bar ──
                _buildTabBar(context, state.activeTab),
                AppSpacing.v24,

                // ── Tab Content ──
                _buildTabContent(context, state),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDurationDropdown(BuildContext context, String selected) {
    final options = ['آخر 7 أيام', 'آخر 30 يوم', 'هذا الشهر', 'الشهر الماضي'];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selected,
          icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 20),
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.black87),
          onChanged: (val) {
            if (val != null) context.read<SharedFinancialCubit>().setDuration(val);
          },
          items: options
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
        ),
      ),
    );
  }

  Widget _buildStatsRow(SharedFinancialState state) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useVertical = constraints.maxWidth < 700;
        final cardW = (constraints.maxWidth - 32) / 3;

        final cards = [
          _buildStatCard(
            'إجمالي الإيرادات',
            '${state.totalGross.toStringAsFixed(2)} ريال',
            'آخر 6 أيام',
            Icons.trending_up_rounded,
            const Color(0xFF3B82F6),
          ),
          _buildStatCard(
            'صافي الإيرادات',
            '${state.netRevenue.toStringAsFixed(2)} ريال',
            'بعد الخصومات',
            Icons.account_balance_wallet_outlined,
            const Color(0xFF10B981),
          ),
          _buildStatCard(
            'إجمالي الطلبات / العمليات',
            '${state.totalOrders}',
            'آخر 6 أيام',
            Icons.shopping_bag_outlined,
            const Color(0xFF8B5CF6),
          ),
        ];

        if (useVertical) {
          return Column(children: [
            cards[0], AppSpacing.v12,
            cards[1], AppSpacing.v12,
            cards[2],
          ]);
        }

        return Row(children: [
          SizedBox(width: cardW, child: cards[0]),
          AppSpacing.h16,
          SizedBox(width: cardW, child: cards[1]),
          AppSpacing.h16,
          SizedBox(width: cardW, child: cards[2]),
        ]);
      },
    );
  }

  Widget _buildStatCard(String label, String value, String sub, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.1),
            radius: 20,
            child: Icon(icon, color: color, size: 20),
          ),
          AppSpacing.h12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.black54, fontSize: 11, fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
                AppSpacing.v4,
                Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, fontFamily: 'Cairo', color: color)),
                const SizedBox(height: 2),
                Text(sub, style: TextStyle(fontSize: 11, color: Colors.grey[500], fontFamily: 'Cairo')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar(BuildContext context, String activeTab) {
    final tabs = [
      {'key': 'revenues', 'label': 'الإيرادات', 'icon': Icons.trending_up_rounded},
      {'key': 'orders', 'label': 'الطلبات', 'icon': Icons.shopping_cart_outlined},
      {'key': 'products', 'label': 'أداء المنتجات / الخدمات', 'icon': Icons.inventory_2_outlined},
      {'key': 'payments', 'label': 'طرق الدفع', 'icon': Icons.payment_rounded},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: tabs.map((t) {
          final selected = activeTab == t['key'];
          return Padding(
            padding: const EdgeInsets.only(left: 10),
            child: InkWell(
              onTap: () => context.read<SharedFinancialCubit>().setTab(t['key'] as String),
              borderRadius: BorderRadius.circular(30),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: selected ? Colors.black : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Icon(t['icon'] as IconData, size: 15, color: selected ? Colors.white : Colors.black54),
                    const SizedBox(width: 7),
                    Text(
                      t['label'] as String,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                        color: selected ? Colors.white : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTabContent(BuildContext context, SharedFinancialState state) {
    switch (state.activeTab) {
      case 'revenues':
        return _buildRevenuesTab(state);
      case 'orders':
        return OrdersBarChart(revenues: state.dailyRevenues);
      case 'products':
        return _buildProductsTab(state);
      case 'payments':
        return _buildPaymentsTab(state);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildRevenuesTab(SharedFinancialState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DoubleLineRevenueChart(revenues: state.dailyRevenues),
        AppSpacing.v24,
        LayoutBuilder(
          builder: (context, constraints) {
            final useVertical = constraints.maxWidth < 750;
            final halfW = (constraints.maxWidth - 16) / 2;

            final daily = _buildDailyDetails(state);
            final summary = _buildCommissionSummary(state);

            if (useVertical) {
              return Column(children: [daily, AppSpacing.v16, summary]);
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: halfW, child: daily),
                AppSpacing.h16,
                SizedBox(width: halfW, child: summary),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildDailyDetails(SharedFinancialState state) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('تفاصيل الإيرادات اليومية',
              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15)),
          AppSpacing.v16,
          ...state.dailyRevenues.reversed.take(3).map((d) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(d.date,
                            style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
                        const SizedBox(height: 2),
                        Text('${d.ordersCount} طلب',
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[500])),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('${d.grossAmount.toStringAsFixed(2)} ريال',
                            style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
                        const SizedBox(height: 2),
                        Text('صافي ${d.netAmount.toStringAsFixed(2)} ريال',
                            style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Color(0xFF10B981))),
                      ],
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildCommissionSummary(SharedFinancialState state) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('ملخص العمليات والعمولات',
              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15)),
          AppSpacing.v16,
          _summaryRow('إجمالي الإيرادات:', '${state.totalGross.toStringAsFixed(2)} ريال', Colors.black87),
          const Divider(height: 20),
          _summaryRow('ضريبة القيمة المضافة (5%):', '- ${state.vat.toStringAsFixed(2)} ريال', Colors.red),
          const Divider(height: 20),
          _summaryRow('صافي الأرباح / المقبوضات:', '${state.payout.toStringAsFixed(2)} ريال', const Color(0xFF10B981),
              bold: true),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, Color valueColor, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(fontFamily: 'Cairo', fontWeight: bold ? FontWeight.bold : FontWeight.normal, fontSize: 13)),
        Text(value,
            style: TextStyle(
                fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: bold ? 16 : 13, color: valueColor)),
      ],
    );
  }

  Widget _buildProductsTab(SharedFinancialState state) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('الأكثر مبيعاً ورواجاً',
              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15)),
          AppSpacing.v16,
          ...state.products.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text('#${p.rank}',
                            style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12)),
                      ),
                    ),
                    AppSpacing.h12,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.productName,
                              style: const TextStyle(
                                  fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.accent)),
                          const SizedBox(height: 2),
                          Text('عدد الوحدات المباعة: ${p.unitsSold}',
                              style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[500])),
                        ],
                      ),
                    ),
                    Text('${p.revenue.toStringAsFixed(2)} ريال',
                        style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildPaymentsTab(SharedFinancialState state) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final useVertical = constraints.maxWidth < 750;
        final halfW = (constraints.maxWidth - 16) / 2;

        final pie = PaymentPieChart(payments: state.paymentMethods);
        final stats = PaymentStatsList(payments: state.paymentMethods);

        if (useVertical) {
          return Column(children: [pie, AppSpacing.v16, stats]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: halfW, child: pie),
            AppSpacing.h16,
            SizedBox(width: halfW, child: stats),
          ],
        );
      },
    );
  }
}
