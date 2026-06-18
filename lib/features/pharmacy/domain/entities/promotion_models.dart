import 'package:flutter/material.dart';

enum PromotionType {
  percentageDiscount,
  fixedDiscount,
  buyXGetY,
  freeShipping,
}

extension PromotionTypeExtension on PromotionType {
  String get arabicName {
    switch (this) {
      case PromotionType.percentageDiscount:
        return 'نسبة مئوية';
      case PromotionType.fixedDiscount:
        return 'قيمة ثابتة';
      case PromotionType.buyXGetY:
        return 'اشتري واحصل';
      case PromotionType.freeShipping:
        return 'شحن مجاني';
    }
  }

  IconData get icon {
    switch (this) {
      case PromotionType.percentageDiscount:
        return Icons.percent_rounded;
      case PromotionType.fixedDiscount:
        return Icons.money_off_rounded;
      case PromotionType.buyXGetY:
        return Icons.card_giftcard_rounded;
      case PromotionType.freeShipping:
        return Icons.local_shipping_outlined;
    }
  }

  Color get color {
    switch (this) {
      case PromotionType.percentageDiscount:
        return const Color(0xFF3B82F6);
      case PromotionType.fixedDiscount:
        return const Color(0xFF10B981);
      case PromotionType.buyXGetY:
        return const Color(0xFF8B5CF6);
      case PromotionType.freeShipping:
        return const Color(0xFFF59E0B);
    }
  }
}

class Promotion {
  final String id;
  final String name;
  final PromotionType type;
  final double? percentageValue; // e.g. 20 for 20%
  final double? fixedValue;      // e.g. 50 SAR
  final int? freeProducts;       // for buyXGetY
  final String? couponCode;
  final DateTime startDate;
  final DateTime endDate;
  final int usageLimit;
  final int usageCount;
  final bool isActive;
  final List<String> targetCategories;
  final List<String> targetRegions;

  const Promotion({
    required this.id,
    required this.name,
    required this.type,
    this.percentageValue,
    this.fixedValue,
    this.freeProducts,
    this.couponCode,
    required this.startDate,
    required this.endDate,
    required this.usageLimit,
    required this.usageCount,
    required this.isActive,
    this.targetCategories = const [],
    this.targetRegions = const [],
  });

  String get displayValue {
    switch (type) {
      case PromotionType.percentageDiscount:
        return '${percentageValue?.toInt()}%';
      case PromotionType.fixedDiscount:
        return '${fixedValue?.toInt()} ريال';
      case PromotionType.buyXGetY:
        return 'اشتري ${freeProducts != null ? freeProducts! + 1 : 2} بسعر 1';
      case PromotionType.freeShipping:
        return 'مجاناً';
    }
  }

  Promotion copyWith({
    String? name,
    PromotionType? type,
    double? percentageValue,
    double? fixedValue,
    int? freeProducts,
    String? couponCode,
    DateTime? startDate,
    DateTime? endDate,
    int? usageLimit,
    bool? isActive,
    List<String>? targetCategories,
    List<String>? targetRegions,
  }) =>
      Promotion(
        id: id,
        name: name ?? this.name,
        type: type ?? this.type,
        percentageValue: percentageValue ?? this.percentageValue,
        fixedValue: fixedValue ?? this.fixedValue,
        freeProducts: freeProducts ?? this.freeProducts,
        couponCode: couponCode ?? this.couponCode,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        usageLimit: usageLimit ?? this.usageLimit,
        usageCount: usageCount,
        isActive: isActive ?? this.isActive,
        targetCategories: targetCategories ?? this.targetCategories,
        targetRegions: targetRegions ?? this.targetRegions,
      );
}
