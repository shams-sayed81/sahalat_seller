import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_order.dart';

class AgriOrderCard extends StatelessWidget {
  final AgriOrder order;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onPrepare;
  final VoidCallback onReady;
  final VoidCallback onDeliver;
  final VoidCallback onViewInvoice;

  const AgriOrderCard({
    super.key,
    required this.order,
    required this.onAccept,
    required this.onReject,
    required this.onPrepare,
    required this.onReady,
    required this.onDeliver,
    required this.onViewInvoice,
  });

  @override
  Widget build(BuildContext context) {
    final double subTotal = order.total / 1.15;
    final double tax = order.total - subTotal;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFFFD8A8), width: 1.2), // Light orange border matching mockups
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Row 1: ID, Priority, Status Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Right: ID and Priority Pill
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
                  _buildPriorityPill(order.priority),
                ],
              ),
              // Left: Status Badge
              _buildStatusBadge(order.status),
            ],
          ),
          AppSpacing.v12,

          // Row 2: Customer Meta (Time, Customer name, Phone)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Icon(Icons.access_time_rounded, size: 14, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  order.timeLabel,
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[600]),
                ),
                _buildDotDivider(),
                Icon(Icons.phone_outlined, size: 14, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  order.customerPhone,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                _buildDotDivider(),
                Icon(Icons.person_outline_rounded, size: 14, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  order.customerName,
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          AppSpacing.v16,

          // Product List Header
          Row(
            children: [
              Icon(Icons.shopping_bag_outlined, size: 16, color: Colors.grey[600]),
              AppSpacing.h8,
              Text(
                'المعدات المطلوبة (${order.items.length})',
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          AppSpacing.v8,

          // Products List Table
          Column(
            children: order.items.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.name,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '${item.price.toStringAsFixed(2)} ريال   x ${item.quantity}',
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          AppSpacing.v12,
          const Divider(height: 1, color: AppColors.border),
          AppSpacing.v12,

          // Financial Summary
          _buildPriceRow('المجموع الفرعي', '${subTotal.toStringAsFixed(2)} ريال'),
          AppSpacing.v4,
          _buildPriceRow('الضريبة (15%)', '${tax.toStringAsFixed(2)} ريال'),
          AppSpacing.v8,
          _buildPriceRow(
            'الإجمالي',
            '${order.total.toStringAsFixed(2)} ريال',
            isTotal: true,
          ),
          AppSpacing.v16,

          // Shipping Address details
          const Text(
            'عنوان التوصيل',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
          ),
          AppSpacing.v4,
          Text(
            order.shippingAddress,
            style: const TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.black87),
          ),
          AppSpacing.v12,

          // Payment Details
          Row(
            children: [
              const Text(
                'طريقة الدفع:',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey),
              ),
              AppSpacing.h8,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.payment_rounded, size: 12, color: Colors.black54),
                    const SizedBox(width: 4),
                    Text(
                      order.paymentMethod,
                      style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (order.deliveryAgentName != null) ...[
            AppSpacing.v8,
            Row(
              children: [
                const Icon(Icons.local_shipping_outlined, size: 14, color: Colors.blue),
                AppSpacing.h8,
                Text(
                  'المندوب: ${order.deliveryAgentName}',
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ],
          AppSpacing.v16,
          const Divider(height: 1, color: AppColors.border),
          AppSpacing.v16,

          // Footer buttons mapping status actions
          Row(
            children: [
              // Invoice button (always on left)
              OutlinedButton.icon(
                onPressed: onViewInvoice,
                icon: const Icon(Icons.receipt_outlined, size: 16),
                label: const Text('فاتورة'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textPrimary,
                  side: const BorderSide(color: AppColors.border),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  textStyle: const TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              AppSpacing.h12,

              // Dynamic main actions based on status
              Expanded(
                child: _buildActionButtons(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriorityPill(String priority) {
    final bool isUrgent = priority == 'عاجل';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isUrgent ? const Color(0xFFFEE2E2) : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isUrgent) ...[
            const Icon(Icons.error_outline, color: AppColors.error, size: 12),
            const SizedBox(width: 4),
          ],
          Text(
            priority,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 10,
              color: isUrgent ? AppColors.error : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bg;
    Color fg;
    String label = status;

    switch (status) {
      case 'طلب جديد':
        bg = const Color(0xFFEFF6FF); // light blue
        fg = const Color(0xFF2563EB);
        break;
      case 'مقبول':
        bg = const Color(0xFFECFDF5); // light green
        fg = const Color(0xFF059669);
        break;
      case 'قيد التجهيز':
        bg = const Color(0xFFFEF3C7); // light yellow
        fg = const Color(0xFFD97706);
        break;
      case 'جاهز للتسليم':
        bg = const Color(0xFFF3E8FF); // light purple
        fg = const Color(0xFF7C3AED);
        break;
      case 'تم التسليم':
        bg = const Color(0xFFF1F5F9); // light grey
        fg = const Color(0xFF475569);
        break;
      default:
        bg = Colors.grey[100]!;
        fg = Colors.black54;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontWeight: FontWeight.bold,
          fontSize: 11,
          color: fg,
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    switch (order.status) {
      case 'طلب جديد':
        return Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onAccept,
                icon: const Icon(Icons.check_circle_outline_rounded, size: 16),
                label: const Text('قبول'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
            AppSpacing.h8,
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onReject,
                icon: const Icon(Icons.cancel_outlined, size: 16),
                label: const Text('رفض'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEF4444),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
          ],
        );
      case 'مقبول':
        return ElevatedButton.icon(
          onPressed: onPrepare,
          icon: const Icon(Icons.handyman_outlined, size: 16),
          label: const Text('بدء التجهيز'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
          ),
        );
      case 'قيد التجهيز':
        return ElevatedButton.icon(
          onPressed: onReady,
          icon: const Icon(Icons.check_circle_outline_rounded, size: 16),
          label: const Text('جاهز للتسليم'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
          ),
        );
      case 'جاهز للتسليم':
        return ElevatedButton.icon(
          onPressed: onDeliver,
          icon: const Icon(Icons.local_shipping_outlined, size: 16),
          label: const Text('تم التسليم'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            fontSize: isTotal ? 14 : 12,
            color: isTotal ? Colors.black87 : Colors.grey[700],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.bold,
            fontSize: isTotal ? 16 : 12,
            color: isTotal ? Colors.black87 : Colors.grey[800],
          ),
        ),
      ],
    );
  }

  Widget _buildDotDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Icon(
        Icons.fiber_manual_record,
        size: 4,
        color: Colors.grey[400],
      ),
    );
  }
}
