import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/feed_company/domain/entities/feed_order.dart';

class FeedInvoiceDialog extends StatelessWidget {
  final FeedOrder order;
  final String? storeName;

  const FeedInvoiceDialog({
    super.key,
    required this.order,
    this.storeName,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double dialogWidth = screenWidth > 750 ? 650 : screenWidth;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        width: dialogWidth,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC), // soft slate background
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Dialog Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 20, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'فاتورة رقم ${order.id}',
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          'فاتورة ضريبية للطلب رقم ${order.id}',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: AppColors.border),

            // Dialog Actions Row (Print and PDF buttons)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.print_rounded, size: 18),
                    label: const Text('طباعة'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                  AppSpacing.h12,
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.download_rounded, size: 18),
                    label: const Text('تحميل PDF'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textPrimary,
                      side: const BorderSide(color: AppColors.border),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable Invoice Body
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Accent top border
                      Container(
                        height: 5,
                        decoration: const BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(8),
                            topRight: Radius.circular(8),
                          ),
                        ),
                      ),

                      // Brand & Company Info Header
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Right Side: Store Branding
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'سهالات',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                    color: AppColors.accent,
                                  ),
                                ),
                                Text(
                                  storeName ?? 'شركة الأعلاف المتميزة',
                                  style: const TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 16,
                                    color: AppColors.accent,
                                  ),
                                ),
                              ],
                            ),
                            // Left Side: Address Details
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'الرياض، المملكة العربية السعودية',
                                  style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey[600]),
                                ),
                                AppSpacing.v4,
                                Text(
                                  'هاتف: +966 50 222 2222',
                                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                                ),
                                Text(
                                  'البريد: feed@sahalat.com',
                                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: Divider(height: 1, color: AppColors.border),
                      ),
                      AppSpacing.v16,

                      // Centered Title
                      const Column(
                        children: [
                          Text(
                            'فاتورة ضريبية',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Colors.black87,
                              letterSpacing: 0.5,
                            ),
                          ),
                          Text(
                            'Tax Invoice',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.v16,

                      // Side-by-Side Metadata Cards
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final bool useVertical = constraints.maxWidth < 500;
                            final children = [
                              // Invoice Info Card
                              Expanded(
                                flex: useVertical ? 0 : 1,
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF8FAFC),
                                    border: Border.all(color: AppColors.border),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'معلومات الفاتورة',
                                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black54),
                                      ),
                                      const Divider(color: AppColors.border),
                                      AppSpacing.v4,
                                      _buildMetaItem('رقم الفاتورة:', order.id),
                                      _buildMetaItem('التاريخ:', _formatArabicDate(order.orderDate)),
                                      _buildMetaItem('حالة الطلب:', order.status),
                                      _buildMetaItem('طريقة الدفع:', order.paymentMethod),
                                    ],
                                  ),
                                ),
                              ),
                              if (!useVertical) AppSpacing.h16,
                              if (useVertical) AppSpacing.v16,
                              // Client Info Card
                              Expanded(
                                flex: useVertical ? 0 : 1,
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF8FAFC),
                                    border: Border.all(color: AppColors.border),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'بيانات العميل',
                                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black54),
                                      ),
                                      const Divider(color: AppColors.border),
                                      AppSpacing.v4,
                                      _buildMetaItem('الاسم:', order.customerName),
                                      _buildMetaItem('الهاتف:', order.customerPhone),
                                      _buildMetaItem('العنوان:', order.shippingAddress),
                                    ],
                                  ),
                                ),
                              ),
                            ];

                            return useVertical ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children) : Row(crossAxisAlignment: CrossAxisAlignment.start, children: children);
                          },
                        ),
                      ),
                      AppSpacing.v16,

                      // Products Table Section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Table Header Row
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: const BoxDecoration(
                                color: AppColors.accent,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(6),
                                  topRight: Radius.circular(6),
                                ),
                              ),
                              child: const Row(
                                children: [
                                  SizedBox(
                                    width: 30,
                                    child: Text(
                                      '#',
                                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'المنتج',
                                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 50,
                                    child: Text(
                                      'الكمية',
                                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 80,
                                    child: Text(
                                      'السعر',
                                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 90,
                                    child: Text(
                                      'الإجمالي',
                                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Colors.white),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Table Rows
                            ...List.generate(order.items.length, (idx) {
                              final item = order.items[idx];
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                decoration: const BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(color: AppColors.border),
                                    left: BorderSide(color: AppColors.border),
                                    right: BorderSide(color: AppColors.border),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 30,
                                      child: Text(
                                        '${idx + 1}',
                                        style: const TextStyle(fontSize: 12, color: Colors.black87),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        item.name,
                                        style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black87),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 50,
                                      child: Text(
                                        '${item.quantity}',
                                        style: const TextStyle(fontSize: 12, color: Colors.black87),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 80,
                                      child: Text(
                                        '${item.price.toStringAsFixed(2)} ريال',
                                        style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.black87),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 90,
                                      child: Text(
                                        '${item.total.toStringAsFixed(2)} ريال',
                                        style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black87),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                      AppSpacing.v16,

                      // Invoice Summary Row
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: SizedBox(
                            width: 280,
                            child: Column(
                              children: [
                                _buildSummaryRow('المجموع الفرعي:', '${order.subTotal.toStringAsFixed(2)} ريال'),
                                AppSpacing.v8,
                                _buildSummaryRow('ضريبة القيمة المضافة (15%):', '${order.tax.toStringAsFixed(2)} ريال'),
                                AppSpacing.v12,
                                // Blue Accent Total container
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: AppColors.accent,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'المجموع الكلي:',
                                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                                      ),
                                      Text(
                                        '${order.total.toStringAsFixed(2)} ريال',
                                        style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      AppSpacing.v24,

                      // Invoice Footer Section
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Column(
                          children: [
                            const Divider(color: AppColors.border),
                            AppSpacing.v12,
                            Text(
                              'السجل التجاري: 3012345678    •    الرقم الضريبي: 2222222222',
                              style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey[600]),
                              textAlign: TextAlign.center,
                            ),
                            AppSpacing.v12,
                            const Text(
                              'شكراً لتعاملكم معنا',
                              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87),
                              textAlign: TextAlign.center,
                            ),
                            AppSpacing.v4,
                            Text(
                              'هذه فاتورة إلكترونية ولا تحتاج إلى ختم أو توقيع',
                              style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey[500]),
                              textAlign: TextAlign.center,
                            ),
                            AppSpacing.v12,
                            Text(
                              'Powered by Sahalat Platform • www.sahalat.sa',
                              style: TextStyle(fontSize: 10, color: Colors.grey[400]),
                              textAlign: TextAlign.center,
                            ),
                            AppSpacing.v16,
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatArabicDate(DateTime date) {
    final months = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];
    final monthName = months[date.month - 1];
    final day = date.day;
    final year = date.year;

    int hour12 = date.hour % 12;
    if (hour12 == 0) hour12 = 12;
    final period = date.hour < 12 ? 'ص' : 'م';
    final minuteStr = date.minute.toString().padLeft(2, '0');
    final hourStr = hour12.toString().padLeft(2, '0');

    return '$day $monthName $year في $hourStr:$minuteStr $period';
  }

  Widget _buildMetaItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 11,
              color: Colors.black54,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                fontSize: 11,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black54),
        ),
        Text(
          value,
          style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87),
        ),
      ],
    );
  }
}
