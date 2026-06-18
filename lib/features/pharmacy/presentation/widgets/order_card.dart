import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/pharmacy/domain/entities/pharmacy_order.dart';

class OrderCard extends StatelessWidget {
  final PharmacyOrder order;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onPrepare;
  final VoidCallback onReady;
  final VoidCallback onDeliver;
  final VoidCallback onViewPrescription;
  final VoidCallback onViewInvoice;

  const OrderCard({
    super.key,
    required this.order,
    required this.onAccept,
    required this.onReject,
    required this.onPrepare,
    required this.onReady,
    required this.onDeliver,
    required this.onViewPrescription,
    required this.onViewInvoice,
  });

  @override
  Widget build(BuildContext context) {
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

          // Prescription Banner Box (If needed)
          if (order.requiresPrescription) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF), // soft blue background
                border: Border.all(color: const Color(0xFFBFDBFE)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.description_outlined, color: AppColors.accent, size: 18),
                      AppSpacing.h8,
                      const Text(
                        'يحتوي على وصفة طبية',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: AppColors.accent,
                        ),
                      ),
                    ],
                  ),
                  OutlinedButton.icon(
                    onPressed: onViewPrescription,
                    icon: const Icon(Icons.assignment_ind_outlined, size: 14),
                    label: const Text('عرض الوصفة'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textPrimary,
                      side: const BorderSide(color: AppColors.border),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
            AppSpacing.v16,
          ],

          // Product List Header
          Row(
            children: [
              Icon(Icons.shopping_bag_outlined, size: 16, color: Colors.grey[600]),
              AppSpacing.h8,
              Text(
                'المنتجات (${order.items.length})',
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
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      '${item.total.toStringAsFixed(2)} ريال   x ${item.quantity}',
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
          _buildPriceRow('المجموع الفرعي', '${order.subTotal.toStringAsFixed(2)} ريال'),
          AppSpacing.v4,
          _buildPriceRow('الضريبة', '${order.tax.toStringAsFixed(2)} ريال'),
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
      case 'جديد':
        bg = const Color(0xFFEFF6FF); // light blue
        fg = const Color(0xFF2563EB);
        label = 'طلب جديد';
        break;
      case 'مقبول':
        bg = const Color(0xFFECFDF5); // light green
        fg = const Color(0xFF059669);
        break;
      case 'قيد التحضير':
        bg = const Color(0xFFFEF3C7); // light yellow
        fg = const Color(0xFFD97706);
        break;
      case 'جاهز':
        bg = const Color(0xFFF3E8FF); // light purple
        fg = const Color(0xFF7C3AED);
        label = 'جاهز للتوصيل';
        break;
      case 'مكتمل':
        bg = const Color(0xFFF1F5F9); // light grey
        fg = const Color(0xFF475569);
        label = 'تم التوصيل';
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
      case 'جديد':
        return Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onAccept,
                icon: const Icon(Icons.check_circle_outline_rounded, size: 16),
                label: const Text('قبول الطلب'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
            AppSpacing.h12,
            Expanded(
              child: ElevatedButton.icon(
                onPressed: onReject,
                icon: const Icon(Icons.cancel_outlined, size: 16),
                label: const Text('رفض الطلب'),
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
          icon: const Icon(Icons.restaurant_menu_rounded, size: 16), // Preparation/kitchen icon
          label: const Text('تحضير الطلب'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
          ),
        );
      case 'قيد التحضير':
        return ElevatedButton.icon(
          onPressed: onReady,
          icon: const Icon(Icons.check_circle_outline_rounded, size: 16),
          label: const Text('جاهز للتوصيل'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
          ),
        );
      case 'جاهز':
        return ElevatedButton.icon(
          onPressed: onDeliver,
          icon: const Icon(Icons.local_shipping_outlined, size: 16),
          label: const Text('تم التوصيل'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
            textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
          ),
        );
      default:
        // Completed orders have no actions beside the invoice button on left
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
