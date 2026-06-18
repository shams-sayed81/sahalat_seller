import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sahalat/features/equipment_company/domain/entities/equipment_model.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/equipment_cubit.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/equipment_state.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';

class EquipmentCatalogView extends StatefulWidget {
  const EquipmentCatalogView({super.key});

  @override
  State<EquipmentCatalogView> createState() => _EquipmentCatalogViewState();
}

class _EquipmentCatalogViewState extends State<EquipmentCatalogView> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final userRole = authState is Authenticated ? authState.user.role : 'user';
    final isManager = userRole == 'admin' || userRole == 'seller';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ── Title & Add Button Row ──
        Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'كتالوج المعدات',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'جميع المعدات البيطرية مع المواصفات التقنية الكاملة',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              if (isManager)
                ElevatedButton.icon(
                  onPressed: () => _showFormDialog(context),
                  icon: const Icon(Icons.add_rounded, size: 16),
                  label: const Text(
                    'إضافة معدة جديدة',
                    style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F172A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
            ],
          ),
        ),

        // ── Search & Filter Controls ──
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          color: Colors.white,
          child: BlocBuilder<EquipmentCubit, EquipmentState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Classification Filters
                  Row(
                    children: [
                      const Text(
                        'التصنيف',
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          child: Row(
                            children: ['الكل', 'أجهزة التشخيص', 'أجهزة الجراحة', 'أجهزة المختبرات'].map((cat) {
                              final count = cat == 'الكل'
                                  ? state.allEquipment.length
                                  : state.allEquipment.where((e) => e.classification == cat).length;
                              final isSelected = state.activeCategory == cat;
                              return Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: ChoiceChip(
                                  label: Text('$cat ($count)', style: const TextStyle(fontFamily: 'Cairo', fontSize: 11)),
                                  selected: isSelected,
                                  onSelected: (selected) {
                                    if (selected) {
                                      context.read<EquipmentCubit>().setCategoryFilter(cat);
                                    }
                                  },
                                  selectedColor: const Color(0xFF0F172A),
                                  labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: isSelected ? Colors.white : Colors.black87),
                                  backgroundColor: const Color(0xFFF1F5F9),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                  showCheckmark: false,
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Status Filters & Search Row
                  Row(
                    children: [
                      const Text(
                        'الحالة',
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
                      ),
                      const SizedBox(width: 12),
                      ...['الكل', 'متاح', 'مؤجر', 'صيانة'].map((status) {
                        final isSelected = state.activeStatus == (status == 'صيانة' ? 'تحت الصيانة' : status);
                        return Padding(
                          padding: const EdgeInsets.only(left: 6.0),
                          child: ChoiceChip(
                            label: Text(status, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11)),
                            selected: isSelected,
                            onSelected: (selected) {
                              if (selected) {
                                context.read<EquipmentCubit>().setStatusFilter(status == 'صيانة' ? 'تحت الصيانة' : status);
                              }
                            },
                            selectedColor: const Color(0xFF0F172A),
                            labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: isSelected ? Colors.white : Colors.black87),
                            backgroundColor: const Color(0xFFF1F5F9),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            showCheckmark: false,
                          ),
                        );
                      }),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: _searchCtrl,
                          onChanged: (val) => context.read<EquipmentCubit>().setSearchQuery(val),
                          decoration: InputDecoration(
                            hintText: 'البحث باسم المعدة، الشركة المصنعة أو الموديل...',
                            hintStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
                            prefixIcon: const Icon(Icons.search, size: 18, color: Colors.grey),
                            contentPadding: const EdgeInsets.symmetric(vertical: 8),
                            filled: true,
                            fillColor: const Color(0xFFF8FAFC),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                            ),
                          ),
                          style: const TextStyle(fontFamily: 'Cairo', fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
        const Divider(color: Color(0xFFE2E8F0), height: 1),

        // ── Grid of Equipment Cards ──
        Expanded(
          child: Container(
            color: const Color(0xFFF8FAFC),
            padding: const EdgeInsets.all(24),
            child: BlocBuilder<EquipmentCubit, EquipmentState>(
              builder: (context, state) {
                final list = state.filteredEquipment;
                if (list.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        const Text(
                          'لا توجد معدات مطابقة للخيارات الحالية.',
                          style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                final screenWidth = MediaQuery.of(context).size.width;
                final crossAxisCount = screenWidth > 1200
                    ? 3
                    : screenWidth > 800
                        ? 2
                        : 1;

                return GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.82,
                  ),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final item = list[index];
                    return _buildEquipmentCard(context, item, isManager);
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEquipmentCard(BuildContext context, EquipmentModel item, bool isManager) {
    Color statusColor;
    Color statusBg;
    if (item.status == 'متاح') {
      statusColor = const Color(0xFF10B981);
      statusBg = const Color(0xFFECFDF5);
    } else if (item.status == 'مؤجر') {
      statusColor = const Color(0xFF2563EB);
      statusBg = const Color(0xFFEFF6FF);
    } else {
      statusColor = const Color(0xFFF59E0B);
      statusBg = const Color(0xFFFFF7ED);
    }

    final isWarrantyActive = item.warrantyStatus == 'سارٍ';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header (Title & Tags)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xFF0F172A),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        _buildBadge(item.classification, const Color(0xFFF1F5F9), const Color(0xFF475569)),
                        const SizedBox(width: 8),
                        _buildBadge(item.status, statusBg, statusColor),
                        const SizedBox(width: 8),
                        _buildBadge('${item.availableQuantity} من ${item.totalQuantity}', const Color(0xFFF1F5F9), const Color(0xFF475569)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Product Image Block
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Stack(
                children: [
                  Image.network(
                    item.imagePath,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, stack) => Container(
                      color: const Color(0xFFF8FAFC),
                      child: const Center(
                        child: Icon(Icons.broken_image_outlined, color: Colors.grey, size: 36),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        item.manufacturer,
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Info specs grid (Manufacturer & Model)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('الشركة المصنعة', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey)),
                  Text(item.manufacturer, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF334155))),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('الموديل', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey)),
                  Text(item.modelName, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF334155))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Price Matrix
          Row(
            children: [
              Expanded(
                child: _buildPriceCell('سعر البيع', '${item.salePrice.toStringAsFixed(0)} ريال', const Color(0xFFECFDF5), const Color(0xFF10B981)),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildPriceCell('تأجير شهري', '${item.monthlyRent.toStringAsFixed(0)} ريال', const Color(0xFFEFF6FF), const Color(0xFF2563EB)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: _buildPriceCell('تأجير سنوي', '${item.yearlyRent.toStringAsFixed(0)} ريال', const Color(0xFFEFF6FF), const Color(0xFF2563EB)),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildPriceCell('تأجير يومي', '${item.dailyRent.toStringAsFixed(0)} ريال', const Color(0xFFFDF4FF), const Color(0xFFD946EF)),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Maintenance & Warranty info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.calendar_month_outlined, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  const Text('الصيانة القادمة: ', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey)),
                  Text(item.nextMaintenance, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF475569))),
                ],
              ),
              Row(
                children: [
                  const Icon(Icons.shield_outlined, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  const Text('الضمان: ', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey)),
                  Text(
                    item.warrantyStatus,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: isWarrantyActive ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Detail button & Edit options
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _showDetailsDialog(context, item),
                  icon: const Icon(Icons.info_outline, size: 14),
                  label: const Text('عرض التفاصيل الكاملة', style: TextStyle(fontFamily: 'Cairo', fontSize: 11)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF0F172A),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              if (isManager) ...[
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () => _showFormDialog(context, item: item),
                  icon: const Icon(Icons.edit_outlined, size: 18, color: Colors.black87),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFFF1F5F9),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (diagCtx) => AlertDialog(
                        title: const Text('تأكيد الحذف', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14)),
                        content: Text('هل أنت متأكد من رغبتك في حذف ${item.name}؟', style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(diagCtx).pop(),
                            child: const Text('إلغاء', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey)),
                          ),
                          TextButton(
                            onPressed: () {
                              context.read<EquipmentCubit>().deleteEquipment(item.id);
                              Navigator.of(diagCtx).pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('تم حذف المعدة بنجاح!', style: TextStyle(fontFamily: 'Cairo'))),
                              );
                            },
                            child: const Text('حذف', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.red)),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Colors.redAccent),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFFFEE2E2),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, Color bg, Color textCol) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 9,
          fontWeight: FontWeight.bold,
          color: textCol,
        ),
      ),
    );
  }

  Widget _buildPriceCell(String label, String value, Color bg, Color valueCol) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.black54)),
          const SizedBox(height: 2),
          Text(value, style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold, color: valueCol)),
        ],
      ),
    );
  }

  void _showDetailsDialog(BuildContext context, EquipmentModel item) {
    int activeTab = 0; // 0: المواصفات, 1: الضمان, 2: الصيانة, 3: السلامة

    showDialog(
      context: context,
      builder: (diagCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            contentPadding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            content: SizedBox(
              width: 500,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ── Header Row (Static) ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${item.manufacturer} - ${item.modelName} | ${item.classification}',
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 11,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(diagCtx).pop(),
                        icon: const Icon(Icons.close, size: 18, color: Color(0xFF64748B)),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // ── Tab Bar (Static) ──
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        _buildDialogTabItem('السلامة', 3, activeTab, (index) => setDialogState(() => activeTab = index)),
                        _buildDialogTabItem('الصيانة', 2, activeTab, (index) => setDialogState(() => activeTab = index)),
                        _buildDialogTabItem('الضمان', 1, activeTab, (index) => setDialogState(() => activeTab = index)),
                        _buildDialogTabItem('المواصفات', 0, activeTab, (index) => setDialogState(() => activeTab = index)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Scrollable Tab Content ──
                  Flexible(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: _buildDialogTabContent(item, activeTab),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDialogTabItem(String label, int index, int activeIndex, Function(int) onTap) {
    final isSelected = index == activeIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    )
                  ]
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? const Color(0xFF0F172A) : const Color(0xFF64748B),
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildDialogTabContent(EquipmentModel item, int activeTab) {
    switch (activeTab) {
      case 0:
        return _buildDialogSpecsTab(item);
      case 1:
        return _buildDialogWarrantyTab(item);
      case 2:
        return _buildDialogMaintenanceTab(item);
      case 3:
        return _buildDialogSafetyTab(item);
      default:
        return _buildDialogSpecsTab(item);
    }
  }

  Widget _buildDialogSpecsTab(EquipmentModel item) {
    // Build additional spec rows in pairs
    final specs = item.additionalSpecs;
    final specPairs = <List<Map<String, String>>>[];
    for (int i = 0; i < specs.length; i += 2) {
      specPairs.add(specs.sublist(i, i + 2 > specs.length ? specs.length : i + 2));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // ── Basic Info + Dimensions ──
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.inventory_2_outlined, size: 14, color: Color(0xFF64748B)),
                      SizedBox(width: 6),
                      Text(
                        'معلومات أساسية',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  _buildDialogInfoRow('الشركة:', item.manufacturer),
                  _buildDialogInfoRow('الموديل:', item.modelName),
                  _buildDialogInfoRow('التصنيف:', item.classification),
                ],
              ),
            ),
            const SizedBox(width: 24),
            if (item.dimensions.isNotEmpty || item.weight.isNotEmpty)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.straighten_outlined, size: 14, color: Color(0xFF64748B)),
                        SizedBox(width: 6),
                        Text(
                          'الأبعاد والوزن',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (item.dimensions.isNotEmpty)
                      _buildDialogInfoRow('الأبعاد:', item.dimensions),
                    if (item.weight.isNotEmpty)
                      _buildDialogInfoRow('الوزن:', item.weight),
                  ],
                ),
              ),
          ],
        ),

        // ── Power Requirements ──
        if (item.powerRequirements.isNotEmpty) ...[
          const Divider(color: Color(0xFFE2E8F0), height: 24),
          Row(
            children: const [
              Icon(Icons.bolt_outlined, size: 14, color: Color(0xFF64748B)),
              SizedBox(width: 6),
              Text(
                'المتطلبات التقنية',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              item.powerRequirements,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 11,
                color: Color(0xFF334155),
              ),
            ),
          ),
        ],

        // ── Additional Specs Grid ──
        if (specs.isNotEmpty) ...[
          const Divider(color: Color(0xFFE2E8F0), height: 24),
          const Text(
            'مواصفات تقنية إضافية',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 8),
          ...specPairs.map((pair) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Expanded(child: _buildDialogSpecBox(pair[0]['label']!, pair[0]['value']!)),
                const SizedBox(width: 12),
                pair.length > 1
                    ? Expanded(child: _buildDialogSpecBox(pair[1]['label']!, pair[1]['value']!))
                    : const Expanded(child: SizedBox()),
              ],
            ),
          )),
        ],

        // ── Pricing ──
        const Divider(color: Color(0xFFE2E8F0), height: 24),
        Row(
          children: const [
            Icon(Icons.payments_outlined, size: 14, color: Color(0xFF64748B)),
            SizedBox(width: 6),
            Text(
              'الأسعار وخيارات الشراء',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildDialogPriceCard('سعر البيع', item.salePrice.toStringAsFixed(0), const Color(0xFF10B981), const Color(0xFFECFDF5), const Color(0xFFD1FAE5))),
            const SizedBox(width: 8),
            Expanded(child: _buildDialogPriceCard('يومي', item.dailyRent.toStringAsFixed(0), const Color(0xFF2563EB), const Color(0xFFEFF6FF), const Color(0xFFDBEAFE))),
            const SizedBox(width: 8),
            Expanded(child: _buildDialogPriceCard('شهري', item.monthlyRent.toStringAsFixed(0), const Color(0xFF8B5CF6), const Color(0xFFF5F3FF), const Color(0xFFE9D5FF))),
            const SizedBox(width: 8),
            Expanded(child: _buildDialogPriceCard('سنوي', item.yearlyRent.toStringAsFixed(0), const Color(0xFF6366F1), const Color(0xFFEEF2FF), const Color(0xFFE0E7FF))),
          ],
        ),
      ],
    );
  }

  Widget _buildDialogWarrantyTab(EquipmentModel item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFBFDBFE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: const [
              Icon(Icons.shield_outlined, color: Color(0xFF2563EB), size: 18),
              SizedBox(width: 8),
              Text(
                'معلومات الضمان',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF1E3A8A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (item.warrantyProvider.isNotEmpty)
            _buildDialogDetailRow('مزود الضمان:', item.warrantyProvider),
          if (item.warrantyStartDate.isNotEmpty)
            _buildDialogDetailRow('تاريخ البداية:', item.warrantyStartDate),
          if (item.warrantyEndDate.isNotEmpty)
            _buildDialogDetailRow(
              'تاريخ الانتهاء:',
              item.warrantyEndDate,
              valueColor: item.warrantyStatus == 'منتهي' ? const Color(0xFFEF4444) : null,
            ),
          const Divider(color: Color(0xFFBFDBFE), height: 20),
          if (item.warrantyCoverage.isNotEmpty)
            _buildDialogDetailRow('التغطية:', item.warrantyCoverage),
        ],
      ),
    );
  }

  Widget _buildDialogMaintenanceTab(EquipmentModel item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF7ED),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFFFEDD5)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: const [
                  Icon(Icons.calendar_month_outlined, color: Color(0xFFF97316), size: 18),
                  SizedBox(width: 8),
                  Text(
                    'جدول الصيانة الدورية',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Color(0xFF7C2D12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildDialogDetailRow('التكرار:', item.maintenanceFrequency),
              if (item.lastMaintenance.isNotEmpty)
                _buildDialogDetailRow('آخر صيانة:', item.lastMaintenance),
              _buildDialogDetailRow(
                'الصيانة القادمة:',
                item.nextMaintenance,
                valueColor: const Color(0xFFF97316),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.picture_as_pdf_outlined, size: 16),
            label: const Text(
              'تحميل دليل الصيانة (PDF)',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF0F172A),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDialogSafetyTab(EquipmentModel item) {
    final guidelines = item.safetyGuidelines.isNotEmpty
        ? item.safetyGuidelines
        : [
            'تأكد من توصيل الجهاز بمصدر طاقة مستقر',
            'اتبع تعليمات الشركة المصنعة عند التشغيل',
            'أجرِ صيانة دورية وفقاً للجدول الزمني المحدد',
          ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'إرشادات السلامة والتشغيل',
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(guidelines.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFFF7ED),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Color(0xFFD97706),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    guidelines[index],
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12,
                      color: Color(0xFF334155),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.picture_as_pdf_outlined, size: 16),
            label: const Text(
              'تحميل دليل التشغيل الكامل (PDF)',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0F172A),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDialogInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              color: Color(0xFF64748B),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogSpecBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 10,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogPriceCard(String label, String value, Color textCol, Color bgCol, Color borderCol) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: bgCol,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: borderCol),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 10,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: textCol,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'ريال',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 10,
              color: textCol,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogDetailRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              color: Color(0xFF475569),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: valueColor ?? const Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }

  void _showFormDialog(BuildContext context, {EquipmentModel? item}) {
    final isEdit = item != null;
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: item?.name);
    final manufacturerCtrl = TextEditingController(text: item?.manufacturer);
    final modelCtrl = TextEditingController(text: item?.modelName);
    final saleCtrl = TextEditingController(text: item?.salePrice.toString());
    final monthlyCtrl = TextEditingController(text: item?.monthlyRent.toString());
    final yearlyCtrl = TextEditingController(text: item?.yearlyRent.toString());
    final dailyCtrl = TextEditingController(text: item?.dailyRent.toString());
    final availableCtrl = TextEditingController(text: item?.availableQuantity.toString() ?? '1');
    final totalCtrl = TextEditingController(text: item?.totalQuantity.toString() ?? '1');

    String classification = item?.classification ?? 'أجهزة التشخيص';
    String status = item?.status ?? 'متاح';
    String warranty = item?.warrantyStatus ?? 'سارٍ';

    showDialog(
      context: context,
      builder: (diagCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(
            isEdit ? 'تعديل بيانات المعدة' : 'إضافة معدة جديدة',
            style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14),
          ),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'اسم المعدة', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                    validator: (v) => v == null || v.isEmpty ? 'يرجى إدخال الاسم' : null,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: manufacturerCtrl,
                          decoration: const InputDecoration(labelText: 'الشركة المصنعة', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                          validator: (v) => v == null || v.isEmpty ? 'يرجى إدخال الشركة' : null,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextFormField(
                          controller: modelCtrl,
                          decoration: const InputDecoration(labelText: 'الموديل', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                          validator: (v) => v == null || v.isEmpty ? 'يرجى إدخال الموديل' : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: classification,
                    decoration: const InputDecoration(labelText: 'التصنيف', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                    items: const ['أجهزة التشخيص', 'أجهزة الجراحة', 'أجهزة المختبرات']
                        .map((c) => DropdownMenuItem(value: c, child: Text(c, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12))))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) classification = val;
                    },
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: status,
                          decoration: const InputDecoration(labelText: 'الحالة', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                          items: const ['متاح', 'مؤجر', 'تحت الصيانة']
                              .map((s) => DropdownMenuItem(value: s, child: Text(s, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12))))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) status = val;
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: warranty,
                          decoration: const InputDecoration(labelText: 'الضمان', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                          items: const ['سارٍ', 'منتهي']
                              .map((w) => DropdownMenuItem(value: w, child: Text(w, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12))))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) warranty = val;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: saleCtrl,
                          decoration: const InputDecoration(labelText: 'سعر البيع', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextFormField(
                          controller: monthlyCtrl,
                          decoration: const InputDecoration(labelText: 'تأجير شهري', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: availableCtrl,
                          decoration: const InputDecoration(labelText: 'الكمية المتاحة', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextFormField(
                          controller: totalCtrl,
                          decoration: const InputDecoration(labelText: 'الكمية الكلية', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(diagCtx).pop(),
              child: const Text('إلغاء', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final newModel = EquipmentModel(
                    id: item?.id ?? 'EQ-00${DateTime.now().millisecond}',
                    name: nameCtrl.text.trim(),
                    classification: classification,
                    status: status,
                    manufacturer: manufacturerCtrl.text.trim(),
                    modelName: modelCtrl.text.trim(),
                    salePrice: double.tryParse(saleCtrl.text) ?? 0,
                    monthlyRent: double.tryParse(monthlyCtrl.text) ?? 0,
                    yearlyRent: double.tryParse(yearlyCtrl.text) ?? 0,
                    dailyRent: double.tryParse(dailyCtrl.text) ?? 0,
                    nextMaintenance: item?.nextMaintenance ?? '2026/01/01',
                    warrantyStatus: warranty,
                    availableQuantity: int.tryParse(availableCtrl.text) ?? 1,
                    totalQuantity: int.tryParse(totalCtrl.text) ?? 1,
                    imagePath: item?.imagePath ?? 'https://images.unsplash.com/photo-1579684389782-64d84b5e901a?w=400',
                  );
                  if (isEdit) {
                    context.read<EquipmentCubit>().updateEquipment(newModel);
                  } else {
                    context.read<EquipmentCubit>().addEquipment(newModel);
                  }
                  Navigator.of(diagCtx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isEdit ? 'تم تحديث بيانات المعدة بنجاح!' : 'تمت إضافة المعدة بنجاح!',
                        style: const TextStyle(fontFamily: 'Cairo'),
                      ),
                      backgroundColor: const Color(0xFF0D9488),
                    ),
                  );
                }
              },
              child: Text(isEdit ? 'حفظ' : 'إضافة', style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF2563EB))),
            ),
          ],
        ),
      ),
    );
  }
}
