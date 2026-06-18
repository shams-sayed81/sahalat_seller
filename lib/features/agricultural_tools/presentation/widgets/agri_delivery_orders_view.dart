import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_delivery_models.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_delivery_cubit.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_delivery_state.dart';
import 'agri_live_tracking_view.dart';

class AgriDeliveryOrdersView extends StatelessWidget {
  const AgriDeliveryOrdersView({super.key});

  void _showTrackingMap(BuildContext context, AgriDeliveryOrder order) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('تتبع المندوب: ${order.agentName}', style: const TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.bold)),
          content: Text('المندوب حالياً في طريقة لتسليم الطلب ${order.id} للعميل ${order.customerName}.\nالعنوان: ${order.address}', style: const TextStyle(fontFamily: 'Cairo', fontSize: 13)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إغلاق', style: TextStyle(fontFamily: 'Cairo')),
            )
          ],
        ),
      ),
    );
  }

  void _showContactAgent(BuildContext context, AgriDeliveryOrder order) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('الاتصال بالمندوب: ${order.agentName}', style: const TextStyle(fontFamily: 'Cairo', fontSize: 16, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.phone_rounded, color: AppColors.success),
                title: const Text('اتصال هاتفي', style: TextStyle(fontFamily: 'Cairo', fontSize: 13)),
                onTap: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('جاري الاتصال بالمندوب...')));
                },
              ),
              ListTile(
                leading: const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.accent),
                title: const Text('إرسال رسالة SMS', style: TextStyle(fontFamily: 'Cairo', fontSize: 13)),
                onTap: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('جاري فتح تطبيق الرسائل...')));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AgriDeliveryCubit, AgriDeliveryState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: AppLoader());
        }

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              const Text(
                'إدارة التوصيل والمناديب',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'تتبع حركة المناديب الميدانية وإدارة شحنات التوصيل الفعالة',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
              AppSpacing.v24,

              // Custom tab bar selector
              _buildTabSelector(context, state.activeTab),
              AppSpacing.v24,

              // Switch view contents
              if (state.activeTab == 'tracking')
                AgriLiveTrackingView(agents: state.agents)
              else
                _buildOrdersList(context, state.orders),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTabSelector(BuildContext context, String activeTab) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () => context.read<AgriDeliveryCubit>().setTab('tracking'),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: activeTab == 'tracking' ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: activeTab == 'tracking'
                      ? [const BoxShadow(color: Color(0x0D000000), blurRadius: 4, offset: Offset(0, 2))]
                      : null,
                ),
                child: Center(
                  child: Text(
                    'التتبع الجغرافي المباشر',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: activeTab == 'tracking' ? FontWeight.bold : FontWeight.normal,
                      fontSize: 13,
                      color: activeTab == 'tracking' ? AppColors.textPrimary : Colors.black54,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: () => context.read<AgriDeliveryCubit>().setTab('orders'),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: activeTab == 'orders' ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: activeTab == 'orders'
                      ? [const BoxShadow(color: Color(0x0D000000), blurRadius: 4, offset: Offset(0, 2))]
                      : null,
                ),
                child: Center(
                  child: Text(
                    'شحنات التوصيل النشطة',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: activeTab == 'orders' ? FontWeight.bold : FontWeight.normal,
                      fontSize: 13,
                      color: activeTab == 'orders' ? AppColors.textPrimary : Colors.black54,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrdersList(BuildContext context, List<AgriDeliveryOrder> orders) {
    if (orders.isEmpty) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          children: [
            Icon(Icons.local_shipping_outlined, size: 72, color: Colors.grey[300]),
            AppSpacing.v16,
            const Text(
              'لا توجد شحنات توصيل نشطة حالياً',
              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black54),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Line 1: ID, Status Badge, Elapsed Time
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        order.id,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      AppSpacing.h8,
                      _buildStatusPill(order.status),
                    ],
                  ),
                  Text(
                    order.timeLabel,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
              AppSpacing.v12,

              // Line 2: Customer, Representative name, Address, Price and Actions Row
              LayoutBuilder(
                builder: (context, constraints) {
                  final bool useVertical = constraints.maxWidth < 600;

                  final mainContent = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Customer & Rep Name
                      Text(
                        'العميل: ${order.customerName}',
                        style: const TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.black87),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'المندوب: ${order.agentName}',
                        style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87),
                      ),
                      AppSpacing.v8,

                      // Shipping Address
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined, size: 14, color: Colors.grey[500]),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              order.address,
                              style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[600]),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.v8,

                      // Total Order Price
                      Text(
                        '${order.price.toStringAsFixed(2)} ريال',
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: AppColors.accent,
                        ),
                      ),
                    ],
                  );

                  final actionButtons = Column(
                    crossAxisAlignment: useVertical ? CrossAxisAlignment.stretch : CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _showTrackingMap(context, order),
                        icon: const Icon(Icons.near_me_rounded, size: 14),
                        label: const Text('تتبع الموقع'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textPrimary,
                          side: const BorderSide(color: AppColors.border),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                          textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                      AppSpacing.v8,
                      OutlinedButton.icon(
                        onPressed: () => _showContactAgent(context, order),
                        icon: const Icon(Icons.chat_bubble_outline_rounded, size: 14),
                        label: const Text('التواصل'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textPrimary,
                          side: const BorderSide(color: AppColors.border),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                          textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                    ],
                  );

                  if (useVertical) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        mainContent,
                        AppSpacing.v16,
                        actionButtons,
                      ],
                    );
                  } else {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(child: mainContent),
                        const SizedBox(width: 16),
                        actionButtons,
                      ],
                    );
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatusPill(String status) {
    Color bg;
    Color fg;

    switch (status) {
      case 'جاهز للاستلام':
        bg = const Color(0xFFEFF6FF); // Light blue
        fg = const Color(0xFF2563EB);
        break;
      case 'قيد التوصيل':
        bg = const Color(0xFFFEF3C7); // Light amber
        fg = const Color(0xFFD97706);
        break;
      case 'تم التوصيل':
        bg = const Color(0xFFECFDF5); // Light green
        fg = const Color(0xFF059669);
        break;
      default:
        bg = const Color(0xFFF1F5F9);
        fg = Colors.black54;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontWeight: FontWeight.bold,
          fontSize: 10,
          color: fg,
        ),
      ),
    );
  }
}
