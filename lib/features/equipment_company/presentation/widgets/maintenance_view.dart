import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sahalat/features/equipment_company/domain/entities/maintenance_model.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/maintenance_cubit.dart';
import 'package:sahalat/features/equipment_company/presentation/cubit/maintenance_state.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';

class MaintenanceView extends StatefulWidget {
  const MaintenanceView({super.key});

  @override
  State<MaintenanceView> createState() => _MaintenanceViewState();
}

class _MaintenanceViewState extends State<MaintenanceView> {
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
        // ── Title & Roster Add Row ──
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
                      'الصيانة والدعم الفني',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'تتبع طلبات الصيانة وتحديث حالات الدعم الفني للأجهزة البيطرية',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _showTicketForm(context),
                icon: const Icon(Icons.add_rounded, size: 16),
                label: const Text(
                  'طلب صيانة جديد',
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
          child: BlocBuilder<MaintenanceCubit, MaintenanceState>(
            builder: (context, state) {
              return Row(
                children: [
                  const Text(
                    'الحالة',
                    style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  const SizedBox(width: 12),
                  ...['الكل', 'جديد', 'معين', 'قيد التنفيذ', 'مكتمل'].map((status) {
                    final isSelected = state.activeFilter == status;
                    return Padding(
                      padding: const EdgeInsets.only(left: 6.0),
                      child: ChoiceChip(
                        label: Text(status, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11)),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) {
                            context.read<MaintenanceCubit>().setFilter(status);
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
                      onChanged: (val) => context.read<MaintenanceCubit>().setSearchQuery(val),
                      decoration: InputDecoration(
                        hintText: 'البحث باسم الجهاز، اسم العميل، أو الفني المكلف...',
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
              );
            },
          ),
        ),
        const Divider(color: Color(0xFFE2E8F0), height: 1),

        // ── Main Content split (Tickets left, Contracts right) ──
        Expanded(
          child: Container(
            color: const Color(0xFFF8FAFC),
            padding: const EdgeInsets.all(24),
            child: BlocBuilder<MaintenanceCubit, MaintenanceState>(
              builder: (context, state) {
                final tickets = state.filteredTickets;
                final contracts = state.contracts;

                final screenW = MediaQuery.of(context).size.width;
                final isWide = screenW > 1000;

                final ticketsPanel = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'طلبات الدعم الفني والصيانة',
                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0F172A)),
                    ),
                    const SizedBox(height: 12),
                    if (tickets.isEmpty)
                      Expanded(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.build_circle_outlined, size: 64, color: Colors.grey[400]),
                              const SizedBox(height: 16),
                              const Text('لا توجد طلبات صيانة مطابقة للبحث حالياً.', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey)),
                            ],
                          ),
                        ),
                      )
                    else
                      Expanded(
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          itemCount: tickets.length,
                          separatorBuilder: (ctx, idx) => const SizedBox(height: 12),
                          itemBuilder: (ctx, idx) {
                            final t = tickets[idx];
                            return _buildTicketCard(context, t, isManager);
                          },
                        ),
                      ),
                  ],
                );

                final contractsPanel = Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'عقود صيانة العملاء النشطة',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0F172A)),
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: ListView.separated(
                          physics: const BouncingScrollPhysics(),
                          itemCount: contracts.length,
                          separatorBuilder: (ctx, idx) => const Divider(color: Color(0xFFF1F5F9), height: 16),
                          itemBuilder: (ctx, idx) {
                            final c = contracts[idx];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(c.clientName, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F172A))),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFECFDF5),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: const Text('نشط', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Color(0xFF10B981), fontWeight: FontWeight.bold)),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text('المعدة: ${c.equipmentName}', style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey)),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('القيمة: ${c.contractValue.toStringAsFixed(2)} ريال', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF2563EB))),
                                    Text('تاريخ الانتهاء: ${c.endDate}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );

                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(flex: 3, child: ticketsPanel),
                      const SizedBox(width: 24),
                      Expanded(flex: 2, child: contractsPanel),
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: ticketsPanel),
                    const SizedBox(height: 24),
                    SizedBox(height: 300, child: contractsPanel),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTicketCard(BuildContext context, MaintenanceTicket t, bool isManager) {
    Color priorityColor;
    Color priorityBg;
    if (t.priority == 'عاجل') {
      priorityColor = const Color(0xFFEF4444);
      priorityBg = const Color(0xFFFEE2E2);
    } else if (t.priority == 'عالي') {
      priorityColor = const Color(0xFFF59E0B);
      priorityBg = const Color(0xFFFEF3C7);
    } else {
      priorityColor = const Color(0xFF64748B);
      priorityBg = const Color(0xFFF1F5F9);
    }

    Color statusColor;
    Color statusBg;
    if (t.status == 'جديد') {
      statusColor = const Color(0xFF2563EB);
      statusBg = const Color(0xFFEFF6FF);
    } else if (t.status == 'قيد التنفيذ') {
      statusColor = const Color(0xFFD946EF);
      statusBg = const Color(0xFFFDF4FF);
    } else if (t.status == 'مكتمل') {
      statusColor = const Color(0xFF10B981);
      statusBg = const Color(0xFFECFDF5);
    } else {
      statusColor = const Color(0xFFF59E0B);
      statusBg = const Color(0xFFFFF7ED);
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                t.id,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF475569)),
              ),
              Row(
                children: [
                  _buildBadge(t.priority, priorityBg, priorityColor),
                  const SizedBox(width: 8),
                  _buildBadge(t.status, statusBg, statusColor),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(t.equipmentName, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0F172A))),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.business_outlined, size: 14, color: Colors.grey),
              const SizedBox(width: 6),
              Text(t.clientName, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.person_outline_rounded, size: 14, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                t.assignedTech.isNotEmpty ? 'الفني: ${t.assignedTech}' : 'لم يعين فني بعد',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: t.assignedTech.isNotEmpty ? const Color(0xFF334155) : Colors.redAccent, fontWeight: t.assignedTech.isNotEmpty ? FontWeight.bold : FontWeight.normal),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(t.description, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF475569))),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          const SizedBox(height: 12),

          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (t.status != 'مكتمل') ...[
                if (t.status == 'جديد' && isManager) ...[
                  ElevatedButton(
                    onPressed: () => _showAssignDialog(context, t.id),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F172A),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text('تعيين فني', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ],
                if (t.status == 'معين') ...[
                  OutlinedButton(
                    onPressed: () => context.read<MaintenanceCubit>().updateTicketStatus(t.id, 'قيد التنفيذ'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFD946EF),
                      side: const BorderSide(color: Color(0xFFFCD34D)),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    child: const Text('بدء العمل', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ],
                if (t.status == 'قيد التنفيذ') ...[
                  ElevatedButton(
                    onPressed: () => context.read<MaintenanceCubit>().updateTicketStatus(t.id, 'مكتمل'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text('إكمال الصيانة', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ],
              ] else ...[
                const Icon(Icons.check_circle_outline, color: Color(0xFF10B981), size: 18),
                const SizedBox(width: 6),
                const Text('تم إكمال الصيانة بنجاح', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Color(0xFF10B981), fontWeight: FontWeight.bold)),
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

  void _showTicketForm(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController();
    final clientCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    String priority = 'عادي';

    showDialog(
      context: context,
      builder: (diagCtx) => AlertDialog(
        title: const Text('إنشاء طلب صيانة جديد', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14)),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'اسم المعدة/الجهاز', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                validator: (v) => v == null || v.isEmpty ? 'يرجى كتابة اسم الجهاز' : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: clientCtrl,
                decoration: const InputDecoration(labelText: 'اسم العميل/العيادة', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                validator: (v) => v == null || v.isEmpty ? 'يرجى كتابة اسم العميل' : null,
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: priority,
                decoration: const InputDecoration(labelText: 'الأولوية', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                items: const ['عادي', 'عالي', 'عاجل']
                    .map((p) => DropdownMenuItem(value: p, child: Text(p, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12))))
                    .toList(),
                onChanged: (val) {
                  if (val != null) priority = val;
                },
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: 'تفاصيل العطل', labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                maxLines: 2,
                validator: (v) => v == null || v.isEmpty ? 'يرجى كتابة التفاصيل' : null,
              ),
            ],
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
                final newTicket = MaintenanceTicket(
                  id: 'SR-2024-00${DateTime.now().millisecond}',
                  equipmentName: nameCtrl.text.trim(),
                  clientName: clientCtrl.text.trim(),
                  assignedTech: '',
                  priority: priority,
                  status: 'جديد',
                  requestDate: '2026-06-09',
                  description: descCtrl.text.trim(),
                );
                context.read<MaintenanceCubit>().addTicket(newTicket);
                Navigator.of(diagCtx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم تسجيل طلب الصيانة بنجاح!', style: TextStyle(fontFamily: 'Cairo'))),
                );
              }
            },
            child: const Text('تسجيل', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF2563EB))),
          ),
        ],
      ),
    );
  }

  void _showAssignDialog(BuildContext context, String ticketId) {
    showDialog(
      context: context,
      builder: (diagCtx) => SimpleDialog(
        title: const Text('اختر الفني المكلف', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14)),
        children: ['م. أحمد السالم', 'م. خالد المطيري', 'م. عبد الرحمن الحربي'].map((tech) {
          return SimpleDialogOption(
            onPressed: () {
              context.read<MaintenanceCubit>().assignTechnician(ticketId, tech);
              Navigator.of(diagCtx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('تم تعيين الفني $tech بنجاح!', style: const TextStyle(fontFamily: 'Cairo'))),
              );
            },
            child: Text(tech, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
          );
        }).toList(),
      ),
    );
  }
}
