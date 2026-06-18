import 'package:flutter/material.dart';

enum AgriPromotionType {
  percentageDiscount,
  fixedDiscount,
  buyXGetY,
  freeShipping,
}

extension AgriPromotionTypeExtension on AgriPromotionType {
  String get arabicName {
    switch (this) {
      case AgriPromotionType.percentageDiscount:
        return 'نسبة مئوية';
      case AgriPromotionType.fixedDiscount:
        return 'قيمة ثابتة';
      case AgriPromotionType.buyXGetY:
        return 'اشتري واحصل';
      case AgriPromotionType.freeShipping:
        return 'شحن مجاني';
    }
  }

  IconData get icon {
    switch (this) {
      case AgriPromotionType.percentageDiscount:
        return Icons.percent_rounded;
      case AgriPromotionType.fixedDiscount:
        return Icons.money_off_rounded;
      case AgriPromotionType.buyXGetY:
        return Icons.card_giftcard_rounded;
      case AgriPromotionType.freeShipping:
        return Icons.local_shipping_outlined;
    }
  }

  Color get color {
    switch (this) {
      case AgriPromotionType.percentageDiscount:
        return const Color(0xFF3B82F6);
      case AgriPromotionType.fixedDiscount:
        return const Color(0xFF10B981);
      case AgriPromotionType.buyXGetY:
        return const Color(0xFF8B5CF6);
      case AgriPromotionType.freeShipping:
        return const Color(0xFFF59E0B);
    }
  }
}

class AgriPromotion {
  final String id;
  final String name;
  final AgriPromotionType type;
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

  const AgriPromotion({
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
      case AgriPromotionType.percentageDiscount:
        return '${percentageValue?.toInt()}%';
      case AgriPromotionType.fixedDiscount:
        return '${fixedValue?.toInt()} ريال';
      case AgriPromotionType.buyXGetY:
        return 'اشتري ${freeProducts != null ? freeProducts! + 1 : 2} بسعر 1';
      case AgriPromotionType.freeShipping:
        return 'مجاناً';
    }
  }

  AgriPromotion copyWith({
    String? name,
    AgriPromotionType? type,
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
      AgriPromotion(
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
