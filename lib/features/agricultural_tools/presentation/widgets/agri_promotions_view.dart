import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_promotion_models.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_promotion_cubit.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_promotion_state.dart';

class AgriPromotionsView extends StatelessWidget {
  const AgriPromotionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AgriPromotionCubit, AgriPromotionState>(
      builder: (context, state) {
        if (state.isLoading) return const Center(child: AppLoader());

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Header ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'التسويق والعروض الترويجية للزراعة',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, fontFamily: 'Cairo'),
                      ),
                      AppSpacing.v4,
                      Text(
                        'إدارة الحملات والكوبونات وعروض الخصم لمعدات وأدوات الزراعة',
                        style: TextStyle(color: Colors.grey[600], fontSize: 13, fontFamily: 'Cairo'),
                      ),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _showCreateDialog(context),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('إنشاء عرض جديد'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                ],
              ),
              AppSpacing.v24,

              // ── Stats Grid ──
              _buildStatsGrid(context, state),
              AppSpacing.v24,

              // ── Active Promotions ──
              if (state.activePromotions.isNotEmpty) ...[
                Row(children: [
                  const Icon(Icons.local_offer_rounded, size: 16, color: Color(0xFF10B981)),
                  AppSpacing.h8,
                  const Text('العروض النشطة حالياً',
                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15)),
                ]),
                AppSpacing.v12,
                ...state.activePromotions.map((p) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _ActivePromoCard(promo: p),
                    )),
                AppSpacing.v8,
              ],

              // ── All Promotions Table ──
              const Text('جميع العروض الترويجية',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15)),
              AppSpacing.v12,
              _buildPromotionsList(context, state),
            ],
          ),
        );
      },
    );
  }

  // ── 2×2 Stats Grid ──────────────────────────────────────────────────────────

  Widget _buildStatsGrid(BuildContext context, AgriPromotionState state) {
    final double width = MediaQuery.of(context).size.width;
    final int crossAxisCount = width > 800 ? 4 : 2;
    final double childAspectRatio = width > 800 ? 1.8 : 1.6;

    final items = [
      _Stat('إجمالي العروض', '${state.promotions.length}', 'عروض حالية ومجدولة', Icons.local_offer_outlined, const Color(0xFF3B82F6)),
      _Stat('العروض النشطة', '${state.activePromotions.length}', 'حملات جارية', Icons.check_circle_outline_rounded, const Color(0xFF10B981)),
      _Stat('إجمالي الاستخدامات', '${state.totalUsage}', 'مرات استخدام الكوبونات', Icons.people_alt_outlined, const Color(0xFF8B5CF6)),
      _Stat('معلومات الحملات', '${state.conversionRate}%', 'متوسط التفاعل والمبيعات', Icons.trending_up_rounded, const Color(0xFFF59E0B)),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final item = items[i];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(item.label,
                      style: const TextStyle(
                          fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black54)),
                  Icon(item.icon, color: item.color, size: 18),
                ],
              ),
              const SizedBox(height: 8),
              Text(item.value,
                  style: TextStyle(
                      fontFamily: 'Cairo', fontSize: 20, fontWeight: FontWeight.bold, color: item.color)),
              const SizedBox(height: 4),
              Text(item.sub,
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey[400])),
            ],
          ),
        );
      },
    );
  }

  // ── Promotions List / Table ──────────────────────────────────────────────────

  Widget _buildPromotionsList(BuildContext context, AgriPromotionState state) {
    if (state.promotions.isEmpty) {
      return Container(
        height: 150,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: Text('لا توجد عروض ترويجية مسجلة حالياً',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey)),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final double minWidth = constraints.maxWidth > 850 ? constraints.maxWidth : 850;

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(12),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: SizedBox(
              width: minWidth,
              child: Column(
                children: [
                  // Table Header
                  Container(
                    color: const Color(0xFFF8FAFC),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: const [
                        Expanded(flex: 4, child: _TH('اسم العرض الترويجي')),
                        Expanded(flex: 2, child: _TH('نوع العرض')),
                        Expanded(flex: 2, child: _TH('القيمة')),
                        Expanded(flex: 2, child: _TH('كوبون التفعيل')),
                        Expanded(flex: 2, child: _TH('تاريخ البدء')),
                        Expanded(flex: 2, child: _TH('تاريخ الانتهاء')),
                        Expanded(flex: 2, child: _TH('الاستخدامات')),
                        Expanded(flex: 2, child: _TH('الحالة')),
                        SizedBox(width: 80), // actions column
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  // Table Rows
                  ...state.promotions.map((p) => _PromoRow(
                        promo: p,
                        onToggle: () => context.read<AgriPromotionCubit>().togglePromotion(p.id),
                        onDelete: () => _confirmDelete(context, p),
                      )),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _confirmDelete(BuildContext context, AgriPromotion promo) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('حذف العرض', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
          content: Text('هل أنت متأكد من حذف العرض "${promo.name}"؟', style: const TextStyle(fontFamily: 'Cairo')),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('إلغاء', style: TextStyle(fontFamily: 'Cairo', color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                context.read<AgriPromotionCubit>().deletePromotion(promo.id);
                Navigator.of(ctx).pop();
              },
              child: const Text('حذف', style: TextStyle(fontFamily: 'Cairo', color: AppColors.error, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  void _showCreateDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: _CreatePromoDialog(
          onSave: (promo) => context.read<AgriPromotionCubit>().addPromotion(promo),
        ),
      ),
    );
  }
}

// ─── Stat Helper ─────────────────────────────────────────────────────────────

class _Stat {
  final String label, value, sub;
  final IconData icon;
  final Color color;
  const _Stat(this.label, this.value, this.sub, this.icon, this.color);
}

// ─── Table Header Cell ────────────────────────────────────────────────────────

class _TH extends StatelessWidget {
  final String label;
  const _TH(this.label);

  @override
  Widget build(BuildContext context) => Text(label,
      style: const TextStyle(
          fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 11, color: Colors.black54));
}

// ─── Active Promo Card ────────────────────────────────────────────────────────

class _ActivePromoCard extends StatelessWidget {
  final AgriPromotion promo;
  const _ActivePromoCard({required this.promo});

  @override
  Widget build(BuildContext context) {
    final color = promo.type.color;
    final progress = promo.usageCount / promo.usageLimit;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('نشط',
                    style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              AppSpacing.h8,
              Expanded(
                child: Text(promo.name,
                    style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
          AppSpacing.v8,
          Row(
            children: [
              Icon(promo.type.icon, color: color, size: 14),
              const SizedBox(width: 4),
              Text(promo.displayValue,
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold, color: color)),
              if (promo.couponCode != null) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(promo.couponCode!,
                      style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold)),
                ),
              ],
            ],
          ),
          AppSpacing.v8,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'حتى ${_formatArabicDateOnly(promo.endDate)}',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey[500]),
              ),
              if (promo.type != AgriPromotionType.buyXGetY)
                Text(
                  '${promo.usageCount} / ${promo.usageLimit}',
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold),
                ),
            ],
          ),
          if (promo.type != AgriPromotionType.buyXGetY) ...[
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                minHeight: 5,
                backgroundColor: Colors.grey[100],
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            AppSpacing.v4,
            Align(
              alignment: Alignment.centerLeft,
              child: Text('نسبة استخدام العرض',
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey[400])),
            ),
          ],
        ],
      ),
    );
  }
}

// ─── Promo Table Row ──────────────────────────────────────────────────────────

class _PromoRow extends StatelessWidget {
  final AgriPromotion promo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const _PromoRow({required this.promo, required this.onToggle, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              // Name
              Expanded(
                flex: 4,
                child: Text(promo.name,
                    style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ),
              // Type
              Expanded(
                flex: 2,
                child: Row(
                  children: [
                    Icon(promo.type.icon, size: 13, color: promo.type.color),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(promo.type.arabicName,
                          style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: promo.type.color),
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ),
              // Value
              Expanded(
                flex: 2,
                child: Text(promo.displayValue,
                    style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold)),
              ),
              // Coupon Code
              Expanded(
                flex: 2,
                child: promo.couponCode != null
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(promo.couponCode!,
                            style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis),
                      )
                    : Text('—', style: TextStyle(color: Colors.grey[400], fontFamily: 'Cairo', fontSize: 12)),
              ),
              // Start Date
              Expanded(
                flex: 2,
                child: Text(
                  _formatArabicDateOnly(promo.startDate),
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 11),
                ),
              ),
              // End Date
              Expanded(
                flex: 2,
                child: Text(
                  _formatArabicDateOnly(promo.endDate),
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 11),
                ),
              ),
              // Usage Count
              Expanded(
                flex: 2,
                child: Text(
                  promo.type == AgriPromotionType.buyXGetY ? '${promo.usageCount}' : '${promo.usageCount} / ${promo.usageLimit}',
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
              // Status Toggle Button
              Expanded(
                flex: 2,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Switch.adaptive(
                    value: promo.isActive,
                    activeThumbColor: const Color(0xFF10B981),
                    onChanged: (val) => onToggle(),
                  ),
                ),
              ),
              // Actions (Delete)
              SizedBox(
                width: 80,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.delete_outline_rounded, color: Colors.grey, size: 18),
                      onPressed: onDelete,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}

// ─── Create Promo Dialog ─────────────────────────────────────────────────────

class _CreatePromoDialog extends StatefulWidget {
  final Function(AgriPromotion) onSave;
  const _CreatePromoDialog({required this.onSave});

  @override
  State<_CreatePromoDialog> createState() => _CreatePromoDialogState();
}

class _CreatePromoDialogState extends State<_CreatePromoDialog> {
  final _nameCtrl = TextEditingController();
  final _valueCtrl = TextEditingController();
  final _freeQtyCtrl = TextEditingController(text: '1');
  final _codeCtrl = TextEditingController();
  final _limitCtrl = TextEditingController(text: '100');
  final _categoriesCtrl = TextEditingController();
  final _regionsCtrl = TextEditingController();

  AgriPromotionType? _type;
  DateTime? _startDate = DateTime.now();
  DateTime? _endDate = DateTime.now().add(const Duration(days: 30));

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 500,
        height: 600,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('إنشاء عرض ترويجي جديد للزراعة',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 16)),
            AppSpacing.v16,
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _field('عنوان العرض *', 'مثال: خصم 10% على شبكات الري', controller: _nameCtrl),
                    AppSpacing.v12,
                    const Text('نوع العرض *',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<AgriPromotionType>(
                      initialValue: _type,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      style: const TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.black87),
                      items: AgriPromotionType.values
                          .map((t) => DropdownMenuItem(value: t, child: Text(t.arabicName)))
                          .toList(),
                      onChanged: (val) => setState(() => _type = val),
                    ),
                    if (_type == AgriPromotionType.percentageDiscount || _type == AgriPromotionType.fixedDiscount) ...[
                      AppSpacing.v12,
                      _field(
                          _type == AgriPromotionType.percentageDiscount ? 'نسبة الخصم (%) *' : 'قيمة الخصم (ريال) *',
                          '0',
                          controller: _valueCtrl,
                          keyboardType: TextInputType.number),
                    ],
                    if (_type == AgriPromotionType.buyXGetY) ...[
                      AppSpacing.v12,
                      _field('عدد المنتجات المجانية (عند شراء 2) *', '1',
                          controller: _freeQtyCtrl, keyboardType: TextInputType.number),
                    ],
                    AppSpacing.v12,
                    _field('كوبون التفعيل (اختياري)', 'مثال: RIY10', controller: _codeCtrl),
                    AppSpacing.v12,
                    _field('الحد الأقصى للاستخدام', '100', controller: _limitCtrl, keyboardType: TextInputType.number),
                    AppSpacing.v12,
                    Row(
                      children: [
                        Expanded(
                          child: _datePicker('تاريخ البدء', _startDate, (d) => setState(() => _startDate = d)),
                        ),
                        AppSpacing.h12,
                        Expanded(
                          child: _datePicker('تاريخ الانتهاء', _endDate, (d) => setState(() => _endDate = d)),
                        ),
                      ],
                    ),
                    AppSpacing.v12,
                    _field('التصنيفات المستهدفة (مفصولة بـ "،")', 'مثال: أدوات الري، أدوات الحراثة', controller: _categoriesCtrl),
                    AppSpacing.v12,
                    _field('المناطق المستهدفة (مفصولة بـ "،")', 'مثال: الرياض، القصيم', controller: _regionsCtrl),
                  ],
                ),
              ),
            ),
            AppSpacing.v16,
            const Divider(height: 1),
            AppSpacing.v12,
            Row(children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('إنشاء العرض',
                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
                ),
              ),
              AppSpacing.h12,
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('إلغاء',
                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, color: Colors.black54)),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  void _save() {
    if (_nameCtrl.text.isEmpty || _type == null) return;
    final promo = AgriPromotion(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameCtrl.text.trim(),
      type: _type!,
      percentageValue: _type == AgriPromotionType.percentageDiscount ? double.tryParse(_valueCtrl.text) : null,
      fixedValue: _type == AgriPromotionType.fixedDiscount ? double.tryParse(_valueCtrl.text) : null,
      freeProducts: _type == AgriPromotionType.buyXGetY ? int.tryParse(_freeQtyCtrl.text) : null,
      couponCode: _codeCtrl.text.trim().isEmpty ? null : _codeCtrl.text.trim(),
      startDate: _startDate ?? DateTime.now(),
      endDate: _endDate ?? DateTime.now().add(const Duration(days: 30)),
      usageLimit: int.tryParse(_limitCtrl.text) ?? 100,
      usageCount: 0,
      isActive: true,
      targetCategories: _categoriesCtrl.text.split('،').map((s) => s.trim()).where((s) => s.isNotEmpty).toList(),
      targetRegions: _regionsCtrl.text.split('،').map((s) => s.trim()).where((s) => s.isNotEmpty).toList(),
    );
    widget.onSave(promo);
    Navigator.of(context).pop();
  }

  Widget _datePicker(String label, DateTime? value, void Function(DateTime) onPicked) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 6),
        InkWell(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: value ?? DateTime.now(),
              firstDate: DateTime(2024),
              lastDate: DateTime(2028),
            );
            if (picked != null) onPicked(picked);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 14, color: Colors.black45),
                const SizedBox(width: 8),
                Text(
                  value != null
                      ? '${value.year}/${value.month.toString().padLeft(2, '0')}/${value.day.toString().padLeft(2, '0')}'
                      : 'mm/dd/yyyy',
                  style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12,
                      color: value != null ? Colors.black87 : Colors.black38),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _field(String label, String hint,
      {TextEditingController? controller, TextInputType? keyboardType}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13, fontFamily: 'Cairo'),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Colors.black)),
          ),
        ),
      ],
    );
  }
}

String _formatArabicDateOnly(DateTime date) {
  final months = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}
