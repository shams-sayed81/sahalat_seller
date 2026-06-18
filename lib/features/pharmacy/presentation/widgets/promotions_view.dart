import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/pharmacy/domain/entities/promotion_models.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/promotion_cubit.dart';
import 'package:sahalat/features/pharmacy/presentation/cubit/promotion_state.dart';

// ─── Main Promotions Screen ───────────────────────────────────────────────────

class PromotionsView extends StatelessWidget {
  const PromotionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PromotionCubit, PromotionState>(
      builder: (context, state) {
        if (state.isLoading) return const Center(child: AppLoader());

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Header ──
              const Text(
                'التسويق والعروض الترويجية',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, fontFamily: 'Cairo'),
              ),
              AppSpacing.v4,
              Text(
                'إدارة الحملات والعروض لجذب المزيد من العملاء',
                style: TextStyle(color: Colors.grey[600], fontSize: 13, fontFamily: 'Cairo'),
              ),
              AppSpacing.v12,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _showCreateDialog(context),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('+ إنشاء عرض جديد'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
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

  Widget _buildStatsGrid(BuildContext context, PromotionState state) {
    final double width = MediaQuery.of(context).size.width;
    final int crossAxisCount = width > 800 ? 4 : 2;
    final double childAspectRatio = width > 800 ? 1.8 : 1.6;

    final items = [
      _Stat('إجمالي العروض', '${state.promotions.length}', 'عروض منذ الآن', Icons.local_offer_outlined, const Color(0xFF3B82F6)),
      _Stat('العروض النشطة', '${state.activePromotions.length}', 'عرض نشط الآن', Icons.check_circle_outline_rounded, const Color(0xFF10B981)),
      _Stat('إجمالي الاستخدامات', '${state.totalUsage}', 'مرة استخدام', Icons.people_alt_outlined, const Color(0xFF8B5CF6)),
      _Stat('معدل التحويل', '${state.conversionRate}%', '+3.2% من الشهر الماضي', Icons.trending_up_rounded, const Color(0xFFF59E0B)),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: childAspectRatio,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final s = items[i];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(s.icon, color: s.color, size: 20),
              const SizedBox(height: 6),
              Text(s.value,
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 20, color: s.color)),
              Text(s.label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.black54)),
              const SizedBox(height: 2),
              Text(s.sub, style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey[400])),
            ],
          ),
        );
      },
    );
  }

  // ── Promotions List ──────────────────────────────────────────────────────────

  Widget _buildPromotionsList(BuildContext context, PromotionState state) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isWide = screenWidth > 850;

    final tableWidget = Container(
      width: isWide ? null : 950,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Header row
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFFF8FAFC),
              borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: const [
                Expanded(flex: 4, child: _TH('اسم العرض')),
                Expanded(flex: 2, child: _TH('النوع')),
                Expanded(flex: 2, child: _TH('القيمة')),
                Expanded(flex: 2, child: _TH('الكود')),
                Expanded(flex: 2, child: _TH('تاريخ البداية')),
                Expanded(flex: 2, child: _TH('تاريخ الانتهاء')),
                Expanded(flex: 2, child: _TH('الاستخدامات')),
                Expanded(flex: 2, child: _TH('الحالة')),
                Expanded(flex: 2, child: _TH('إجراءات')),
              ],
            ),
          ),
          const Divider(height: 1),
          ...state.promotions.map((p) => _PromoRow(
                promo: p,
                onToggle: () => context.read<PromotionCubit>().togglePromotion(p.id),
                onDelete: () => context.read<PromotionCubit>().deletePromotion(p.id),
              )),
        ],
      ),
    );

    if (isWide) {
      return tableWidget;
    } else {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: tableWidget,
      );
    }
  }

  void _showCreateDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => _CreatePromotionDialog(
        onSave: (promo) => context.read<PromotionCubit>().addPromotion(promo),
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
  final Promotion promo;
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
              if (promo.type != PromotionType.buyXGetY)
                Text(
                  '${promo.usageCount} / ${promo.usageLimit}',
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold),
                ),
            ],
          ),
          if (promo.type != PromotionType.buyXGetY) ...[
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
              child: Text('الاستخدامات',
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
  final Promotion promo;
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
              // Usage
              Expanded(
                flex: 2,
                child: Text(
                  promo.type == PromotionType.buyXGetY
                      ? '${promo.usageCount}'
                      : '${promo.usageCount} / ${promo.usageLimit}',
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 12),
                ),
              ),
              // Status
              Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: promo.isActive ? Colors.black : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    promo.isActive ? 'نشط' : 'متوقف',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: promo.isActive ? Colors.white : Colors.black54,
                    ),
                  ),
                ),
              ),
              // Actions
              Expanded(
                flex: 2,
                child: Row(
                  children: [
                    _iconBtn(
                      promo.isActive ? Icons.pause_circle_outline_rounded : Icons.play_circle_outline_rounded,
                      promo.isActive ? const Color(0xFFF59E0B) : const Color(0xFF10B981),
                      onToggle,
                    ),
                    const SizedBox(width: 4),
                    _iconBtn(Icons.delete_outline_rounded, AppColors.error, onDelete),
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

  Widget _iconBtn(IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Icon(icon, size: 18, color: color),
      ),
    );
  }
}

// ─── Create Promotion Dialog ──────────────────────────────────────────────────

class _CreatePromotionDialog extends StatefulWidget {
  final void Function(Promotion) onSave;
  const _CreatePromotionDialog({required this.onSave});

  @override
  State<_CreatePromotionDialog> createState() => _CreatePromotionDialogState();
}

class _CreatePromotionDialogState extends State<_CreatePromotionDialog> {
  final _nameCtrl = TextEditingController();
  final _codeCtrl = TextEditingController(text: 'SAVE20');
  final _limitCtrl = TextEditingController(text: '100');
  final _categoriesCtrl = TextEditingController(text: 'أدوية، مكملات غذائية');
  final _regionsCtrl = TextEditingController(text: 'الرياض، العليا، الياسمين');
  final _valueCtrl = TextEditingController();
  final _freeQtyCtrl = TextEditingController(text: '1');
  PromotionType? _type;
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void dispose() {
    for (final c in [_nameCtrl, _codeCtrl, _limitCtrl, _categoriesCtrl, _regionsCtrl, _valueCtrl, _freeQtyCtrl]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      insetPadding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('إنشاء عرض ترويجي جديد',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 17)),
              IconButton(icon: const Icon(Icons.close_rounded), onPressed: () => Navigator.of(context).pop()),
            ]),
            AppSpacing.v4,
            Text('إنشاء حملة تسويقية أو عرض ترويجي لجذب العملاء',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[600])),
            AppSpacing.v16,

            _field('اسم العرض', 'خصم 20% على جميع المضادات الحيوية', controller: _nameCtrl),
            AppSpacing.v12,

            // Type dropdown
            const Text('نوع العرض',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(height: 6),
            Container(
              decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(8)),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<PromotionType>(
                  value: _type,
                  isExpanded: true,
                  hint: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text('اختر نوع العرض',
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.black45)),
                  ),
                  icon: const Padding(padding: EdgeInsets.only(left: 12), child: Icon(Icons.keyboard_arrow_down_rounded)),
                  onChanged: (v) => setState(() => _type = v),
                  items: PromotionType.values.map((t) => DropdownMenuItem(
                        value: t,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(children: [
                            Icon(t.icon, size: 16, color: t.color),
                            AppSpacing.h8,
                            Text(t.arabicName, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13)),
                          ]),
                        ),
                      )).toList(),
                ),
              ),
            ),
            AppSpacing.v12,

            // Conditional value field
            if (_type == PromotionType.buyXGetY) ...[
              _field('عدد المنتجات المجانية', '1', controller: _freeQtyCtrl, keyboardType: TextInputType.number),
              AppSpacing.v12,
            ] else if (_type != null) ...[
              _field(
                _type == PromotionType.percentageDiscount ? 'نسبة الخصم (%)' : 'قيمة الخصم (ريال)',
                _type == PromotionType.percentageDiscount ? '20' : '50',
                controller: _valueCtrl,
                keyboardType: TextInputType.number,
              ),
              AppSpacing.v12,
            ],

            _field('كود الخصم (اختياري)', 'SAVE20', controller: _codeCtrl),
            AppSpacing.v12,

            // Dates
            Row(children: [
              Expanded(child: _datePicker('تاريخ البداية', _startDate, (d) => setState(() => _startDate = d))),
              AppSpacing.h12,
              Expanded(child: _datePicker('تاريخ الانتهاء', _endDate, (d) => setState(() => _endDate = d))),
            ]),
            AppSpacing.v12,

            _field('حد الاستخدام (اختياري)', '100', controller: _limitCtrl, keyboardType: TextInputType.number),
            AppSpacing.v12,
            _field('الفئات المستهدفة (اختياري)', 'أدوية، مكملات غذائية', controller: _categoriesCtrl),
            AppSpacing.v12,
            _field('المناطق المستهدفة (اختياري)', 'الرياض، العليا، الياسمين', controller: _regionsCtrl),
            AppSpacing.v24,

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
    final promo = Promotion(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameCtrl.text.trim(),
      type: _type!,
      percentageValue: _type == PromotionType.percentageDiscount ? double.tryParse(_valueCtrl.text) : null,
      fixedValue: _type == PromotionType.fixedDiscount ? double.tryParse(_valueCtrl.text) : null,
      freeProducts: _type == PromotionType.buyXGetY ? int.tryParse(_freeQtyCtrl.text) : null,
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
              lastDate: DateTime(2026),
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
