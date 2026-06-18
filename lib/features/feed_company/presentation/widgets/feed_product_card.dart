import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/feed_company/domain/entities/feed_product.dart';

class FeedProductCard extends StatelessWidget {
  final FeedProduct product;
  final VoidCallback onEdit;

  const FeedProductCard({
    super.key,
    required this.product,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final bool isExpired = product.expiryDate.isBefore(DateTime.now());
    final bool isLowStock = product.availableQuantity <= product.warningThreshold;
    
    // Format expiry date natively (e.g. MM/dd/yyyy)
    final String month = product.expiryDate.month.toString().padLeft(2, '0');
    final String day = product.expiryDate.day.toString().padLeft(2, '0');
    final String year = product.expiryDate.year.toString();
    final String formattedExpiry = '$month/$day/$year';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header: Product Name and Prescription Tag
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        fontFamily: 'Cairo',
                        color: Colors.black87,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      product.scientificName,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (product.requiresPrescription) ...[
                AppSpacing.h8,
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'وصفة',
                    style: TextStyle(
                      color: AppColors.error,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ],
            ],
          ),
          AppSpacing.v12,

          // Active Ingredient Container (Light Blue Box)
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'المادة الفعالة',
                  style: TextStyle(
                    color: Color(0xFF2563EB),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                AppSpacing.v4,
                Text(
                  '${product.activeIngredient} - ${product.concentration} ${product.dosageForm}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          AppSpacing.v12,

          // Tags Row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildOutlineTag(product.classification),
                AppSpacing.h8,
                if (product.subClassification.isNotEmpty)
                  _buildOutlineTag(product.subClassification),
              ],
            ),
          ),
          AppSpacing.v16,

          // Stock and Expiry Details Grid
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Stock Column
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'المخزون',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 11,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  AppSpacing.v4,
                  Text(
                    'وحدة ${product.availableQuantity}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      fontFamily: 'Cairo',
                      color: isLowStock ? AppColors.error : Colors.black87,
                    ),
                  ),
                ],
              ),
              // Expiry Column
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'الصلاحية',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 11,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  AppSpacing.v4,
                  Text(
                    '${isExpired ? 'منتهية' : 'صالحة'} ($formattedExpiry)',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      fontFamily: 'Cairo',
                      color: isExpired ? AppColors.error : AppColors.success,
                    ),
                  ),
                ],
              ),
            ],
          ),
          AppSpacing.v12,
          const Divider(height: 1, color: AppColors.border),
          AppSpacing.v12,

          // Footer: Batch, Prices, and Edit Action
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Batch & Prices Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'الدفعة: ${product.batchNumber}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                    AppSpacing.v4,
                    Row(
                      children: [
                        Text(
                          '${product.sellingPrice.toStringAsFixed(2)} ريال',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xFF10B981), // Emerald green
                            fontFamily: 'Cairo',
                          ),
                        ),
                        if (product.basePrice > product.sellingPrice) ...[
                          AppSpacing.h8,
                          Text(
                            '${product.basePrice.toStringAsFixed(2)} ريال',
                            style: const TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: Colors.grey,
                              fontSize: 11,
                              fontFamily: 'Cairo',
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              // Edit button
              OutlinedButton(
                onPressed: onEdit,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  'تعديل',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOutlineTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC), // very soft slate/blue-grey
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.black54,
          fontSize: 11,
          fontFamily: 'Cairo',
        ),
      ),
    );
  }
}
