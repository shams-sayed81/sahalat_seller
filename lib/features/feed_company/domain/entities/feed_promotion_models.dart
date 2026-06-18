import 'package:flutter/material.dart';

enum FeedPromotionType {
  percentageDiscount,
  fixedDiscount,
  buyXGetY,
  freeShipping,
}

extension FeedPromotionTypeExtension on FeedPromotionType {
  String get arabicName {
    switch (this) {
      case FeedPromotionType.percentageDiscount:
        return 'نسبة مئوية';
      case FeedPromotionType.fixedDiscount:
        return 'قيمة ثابتة';
      case FeedPromotionType.buyXGetY:
        return 'اشتري واحصل';
      case FeedPromotionType.freeShipping:
        return 'شحن مجاني';
    }
  }

  IconData get icon {
    switch (this) {
      case FeedPromotionType.percentageDiscount:
        return Icons.percent_rounded;
      case FeedPromotionType.fixedDiscount:
        return Icons.money_off_rounded;
      case FeedPromotionType.buyXGetY:
        return Icons.card_giftcard_rounded;
      case FeedPromotionType.freeShipping:
        return Icons.local_shipping_outlined;
    }
  }

  Color get color {
    switch (this) {
      case FeedPromotionType.percentageDiscount:
        return const Color(0xFF3B82F6);
      case FeedPromotionType.fixedDiscount:
        return const Color(0xFF10B981);
      case FeedPromotionType.buyXGetY:
        return const Color(0xFF8B5CF6);
      case FeedPromotionType.freeShipping:
        return const Color(0xFFF59E0B);
    }
  }
}

class FeedPromotion {
  final String id;
  final String name;
  final FeedPromotionType type;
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

  const FeedPromotion({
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
      case FeedPromotionType.percentageDiscount:
        return '${percentageValue?.toInt()}%';
      case FeedPromotionType.fixedDiscount:
        return '${fixedValue?.toInt()} ريال';
      case FeedPromotionType.buyXGetY:
        return 'اشتري ${freeProducts != null ? freeProducts! + 1 : 2} بسعر 1';
      case FeedPromotionType.freeShipping:
        return 'مجاناً';
    }
  }

  FeedPromotion copyWith({
    String? name,
    FeedPromotionType? type,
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
      FeedPromotion(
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
