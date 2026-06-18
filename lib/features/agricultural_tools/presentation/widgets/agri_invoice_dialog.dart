import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_order.dart';

class AgriInvoiceDialog extends StatelessWidget {
  final AgriOrder order;

  const AgriInvoiceDialog({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final double subTotal = order.total / 1.15;
    final double tax = order.total - subTotal;

    final String month = order.orderDate.month.toString().padLeft(2, '0');
    final String day = order.orderDate.day.toString().padLeft(2, '0');
    final String year = order.orderDate.year.toString();
    final String formattedDate = '$month/$day/$year';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(24),
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Invoice Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'فاتورة ضريبية مبسطة',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          'رقم الفاتورة: ${order.id}',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                      splashRadius: 20,
                    ),
                  ],
                ),
                AppSpacing.v16,
                const Divider(height: 1, color: AppColors.border),
                AppSpacing.v16,

                // Store & Client Information
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'البائع:',
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'مركز الأدوات الزراعية الحديثة',
                            style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'الرقم الضريبي: 300099999900003',
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey[700]),
                          ),
                          Text(
                            'الرياض، المملكة العربية السعودية',
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey[700]),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'العميل:',
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            order.customerName,
                            style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            order.customerPhone,
                            style: TextStyle(fontSize: 11, color: Colors.grey[700]),
                          ),
                          Text(
                            order.shippingAddress,
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey[700]),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                AppSpacing.v16,
                const Divider(height: 1, color: AppColors.border),
                AppSpacing.v16,

                // Invoice Date & Payment method info
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'التاريخ: $formattedDate',
                      style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[700]),
                    ),
                    Text(
                      'طريقة الدفع: ${order.paymentMethod}',
                      style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[700]),
                    ),
                  ],
                ),
                AppSpacing.v16,

                // Itemized Table Header
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: const [
                      Expanded(
                        child: Text(
                          'البند',
                          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                      Text(
                        'الكمية',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                      SizedBox(width: 32),
                      Text(
                        'السعر',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                      SizedBox(width: 32),
                      Text(
                        'المجموع',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),

                // Itemized items list
                ...order.items.map((item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.name,
                              style: const TextStyle(fontFamily: 'Cairo', fontSize: 12),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            '${item.quantity}',
                            style: const TextStyle(fontSize: 12),
                          ),
                          const SizedBox(width: 44),
                           Text(
                            item.price.toStringAsFixed(2),
                            style: const TextStyle(fontSize: 12),
                          ),
                          const SizedBox(width: 44),
                          Text(
                            item.total.toStringAsFixed(2),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ],
                      ),
                    )),
                AppSpacing.v16,
                const Divider(height: 1, color: AppColors.border),
                AppSpacing.v16,

                // Totals summary
                _buildSummaryRow('المجموع الفرعي (غير شامل الضريبة)', '${subTotal.toStringAsFixed(2)} ريال'),
                AppSpacing.v8,
                _buildSummaryRow('ضريبة القيمة المضافة (15%)', '${tax.toStringAsFixed(2)} ريال'),
                AppSpacing.v12,
                _buildSummaryRow(
                  'المجموع الكلي (شامل الضريبة)',
                  '${order.total.toStringAsFixed(2)} ريال',
                  isTotal: true,
                ),
                AppSpacing.v24,

                // Print and Download Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('قيد إرسال الفاتورة للطابعة...')),
                          );
                        },
                        icon: const Icon(Icons.print_rounded),
                        label: const Text('طباعة'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.textPrimary,
                          side: const BorderSide(color: AppColors.border),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم تحميل ملف PDF بنجاح!')),
                          );
                        },
                        icon: const Icon(Icons.download_rounded),
                        label: const Text('تحميل PDF'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            fontSize: isTotal ? 13 : 11,
            color: isTotal ? Colors.black87 : Colors.grey[700],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.bold,
            fontSize: isTotal ? 15 : 12,
            color: isTotal ? Colors.black87 : Colors.grey[800],
          ),
        ),
      ],
    );
  }
}
