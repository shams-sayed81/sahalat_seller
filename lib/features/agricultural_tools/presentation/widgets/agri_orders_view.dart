import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_order.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_orders_cubit.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_orders_state.dart';
import 'agri_order_card.dart';
import 'agri_invoice_dialog.dart';

class AgriOrdersView extends StatelessWidget {
  const AgriOrdersView({super.key});

  void _showInvoiceDialog(BuildContext context, AgriOrder order) {
    showDialog(
      context: context,
      builder: (ctx) => AgriInvoiceDialog(order: order),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AgriOrdersCubit, AgriOrdersState>(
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
              // Title Header
              const Text(
                'إدارة طلبات العملاء',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'متابعة حالة الطلبات وتجهيزها وتسليمها للمندوبين',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
              AppSpacing.v24,

              // Status filter tabs (Horizontal Scrollable list)
              _buildStatusTabs(context, state.activeStatusFilter),
              AppSpacing.v16,

              // Priority Filter row
              _buildPriorityFilter(context, state.activePriorityFilter),
              AppSpacing.v16,

              // Count header
              Text(
                'الطلبات (${state.filteredOrders.length})',
                style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14),
              ),
              AppSpacing.v12,

              // Orders list or Empty view
              if (state.filteredOrders.isEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 60),
                  child: Column(
                    children: [
                      Icon(Icons.shopping_bag_outlined, size: 72, color: Colors.grey[300]),
                      AppSpacing.v16,
                      const Text(
                        'لا توجد طلبات مطابقة لخيارات الفلترة المحددة',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black54),
                      ),
                    ],
                  ),
                )
              else
                ...state.filteredOrders.map((order) {
                  return AgriOrderCard(
                    order: order,
                    onAccept: () => context.read<AgriOrdersCubit>().acceptOrder(order.id),
                    onReject: () => context.read<AgriOrdersCubit>().rejectOrder(order.id),
                    onPrepare: () => context.read<AgriOrdersCubit>().prepareOrder(order.id),
                    onReady: () => context.read<AgriOrdersCubit>().markAsReady(order.id),
                    onDeliver: () => context.read<AgriOrdersCubit>().markAsDelivered(order.id),
                    onViewInvoice: () => _showInvoiceDialog(context, order),
                  );
                }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatusTabs(BuildContext context, String activeStatus) {
    final statuses = [
      {'id': 'الكل', 'label': 'الكل'},
      {'id': 'طلب جديد', 'label': 'جديد'},
      {'id': 'مقبول', 'label': 'مقبول'},
      {'id': 'قيد التجهيز', 'label': 'تحت التجهيز'},
      {'id': 'جاهز للتسليم', 'label': 'جاهز للتسليم'},
      {'id': 'تم التسليم', 'label': 'تم التوصيل'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(4),
        child: Row(
          children: statuses.map((s) {
            final isSelected = activeStatus == s['id'];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2.0),
              child: InkWell(
                onTap: () => context.read<AgriOrdersCubit>().setStatusFilter(s['id']!),
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: isSelected
                        ? [const BoxShadow(color: Color(0x0D000000), blurRadius: 4, offset: Offset(0, 2))]
                        : null,
                  ),
                  child: Text(
                    s['label']!,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 12,
                      color: isSelected ? AppColors.textPrimary : Colors.black54,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildPriorityFilter(BuildContext context, String activePriority) {
    final priorities = ['الكل', 'عاجل', 'عادي'];

    return Row(
      children: [
        const Text(
          'الأولوية:',
          style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.black54),
        ),
        const SizedBox(width: 8),
        ...priorities.map((p) {
          final isSelected = activePriority == p;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ChoiceChip(
              label: Text(p, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  context.read<AgriOrdersCubit>().setPriorityFilter(p);
                }
              },
              selectedColor: Colors.black,
              backgroundColor: const Color(0xFFF1F5F9),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          );
        }),
      ],
    );
  }
}
