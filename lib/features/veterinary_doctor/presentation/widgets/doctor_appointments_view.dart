import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_appointments_cubit.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_appointments_state.dart';
import 'doctor_booking_dialog.dart';

class DoctorAppointmentsView extends StatefulWidget {
  const DoctorAppointmentsView({super.key});

  @override
  State<DoctorAppointmentsView> createState() => _DoctorAppointmentsViewState();
}

class _DoctorAppointmentsViewState extends State<DoctorAppointmentsView> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _selectDate(BuildContext context) async {
    final cubit = context.read<DoctorAppointmentsCubit>();
    final picked = await showDatePicker(
      context: context,
      initialDate: cubit.state.selectedDate,
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2027, 12, 31),
    );
    if (picked != null) {
      cubit.selectDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
                      'إدارة المواعيد',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'جدول المواعيد اليومي وحجز المواعيد الجديدة',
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
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (diagCtx) => DoctorBookingDialog(
                      onSave: (newApp) {
                        context.read<DoctorAppointmentsCubit>().addAppointment(newApp);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('تم حجز الموعد بنجاح!', style: TextStyle(fontFamily: 'Cairo')),
                            backgroundColor: Color(0xFF0D9488),
                          ),
                        );
                      },
                    ),
                  );
                },
                icon: const Icon(Icons.add, size: 16),
                label: const Text(
                  'حجز موعد جديد',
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
        BlocBuilder<DoctorAppointmentsCubit, DoctorAppointmentsState>(
          builder: (context, state) {
            int todayCount = state.appointments.where((app) =>
              app.date.year == state.selectedDate.year &&
              app.date.month == state.selectedDate.month &&
              app.date.day == state.selectedDate.day).length;

            int upcomingCount = state.appointments.where((app) => app.status == 'قادمة').length;
            int completedCount = state.appointments.where((app) => app.status == 'مكتملة').length;
            int cancelledCount = state.appointments.where((app) => app.status == 'ملغاة').length;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final double cardWidth = (constraints.maxWidth - 48) / 4;
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildKpiCard(
                        title: 'اليوم',
                        value: todayCount.toString(),
                        icon: Icons.calendar_today_rounded,
                        iconColor: const Color(0xFF3B82F6),
                        width: cardWidth,
                      ),
                      const SizedBox(width: 16),
                      _buildKpiCard(
                        title: 'قادمة',
                        value: upcomingCount.toString(),
                        icon: Icons.access_time_rounded,
                        iconColor: const Color(0xFF10B981),
                        width: cardWidth,
                      ),
                      const SizedBox(width: 16),
                      _buildKpiCard(
                        title: 'مكتملة',
                        value: completedCount.toString(),
                        icon: Icons.check_circle_outline_rounded,
                        iconColor: const Color(0xFF10B981),
                        width: cardWidth,
                      ),
                      const SizedBox(width: 16),
                      _buildKpiCard(
                        title: 'ملغاة',
                        value: cancelledCount.toString(),
                        icon: Icons.cancel_outlined,
                        iconColor: const Color(0xFFEF4444),
                        width: cardWidth,
                      ),
                    ],
                  );
                },
              ),
            );
          },
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          color: Colors.white,
          child: Row(
            children: [
              SizedBox(
                width: 160,
                child: BlocBuilder<DoctorAppointmentsCubit, DoctorAppointmentsState>(
                  builder: (context, state) {
                    return DropdownButtonFormField<String>(
                      initialValue: state.statusFilter,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        prefixIcon: const Icon(Icons.filter_list_rounded, size: 18, color: Colors.grey),
                      ),
                      onChanged: (val) {
                        if (val != null) {
                          context.read<DoctorAppointmentsCubit>().filterByStatus(val);
                        }
                      },
                      items: const [
                        DropdownMenuItem(value: 'الكل', child: Text('جميع الحالات', style: TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                        DropdownMenuItem(value: 'اليوم', child: Text('اليوم', style: TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                        DropdownMenuItem(value: 'قادمة', child: Text('قادمة', style: TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                        DropdownMenuItem(value: 'مكتملة', child: Text('مكتملة', style: TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                        DropdownMenuItem(value: 'ملغاة', child: Text('ملغاة', style: TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              InkWell(
                onTap: () => _selectDate(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFCBD5E1)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: BlocBuilder<DoctorAppointmentsCubit, DoctorAppointmentsState>(
                    builder: (context, state) {
                      final d = state.selectedDate;
                      return Row(
                        children: [
                          const Icon(Icons.calendar_month_outlined, size: 16, color: Colors.grey),
                          const SizedBox(width: 8),
                          Text(
                            '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (val) {
                    context.read<DoctorAppointmentsCubit>().searchAppointments(val);
                  },
                  decoration: InputDecoration(
                    hintText: 'البحث بالاسم أو رقم الجوال...',
                    hintStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey),
                    prefixIcon: const Icon(Icons.search_rounded, color: Colors.grey),
                    suffixIcon: _searchCtrl.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 16),
                            onPressed: () {
                              _searchCtrl.clear();
                              context.read<DoctorAppointmentsCubit>().searchAppointments('');
                            },
                          )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    filled: true,
                    fillColor: const Color(0xFFF8FAFC),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                    ),
                  ),
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        const Divider(color: Color(0xFFE2E8F0), height: 1),
        Expanded(
          child: Container(
            color: const Color(0xFFF8FAFC),
            padding: const EdgeInsets.all(24),
            child: BlocBuilder<DoctorAppointmentsCubit, DoctorAppointmentsState>(
              builder: (context, state) {
                final list = state.filteredAppointments;
                if (list.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.calendar_today_outlined, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        const Text(
                          'لا توجد مواعيد للتاريخ أو الفلتر المحدد',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 13,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  itemCount: list.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final app = list[index];
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                app.patientName,
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${app.time} - ${app.caseType}',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 11,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: app.status == 'مكتملة'
                                  ? const Color(0xFFD1FAE5)
                                  : (app.status == 'ملغاة'
                                      ? const Color(0xFFFEE2E2)
                                      : const Color(0xFFDBEAFE)),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              app.status,
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: app.status == 'مكتملة'
                                    ? const Color(0xFF065F46)
                                    : (app.status == 'ملغاة'
                                        ? const Color(0xFF991B1B)
                                        : const Color(0xFF1E40AF)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKpiCard({
    required String title,
    required String value,
    required IconData icon,
    required Color iconColor,
    required double width,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                value,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          Icon(icon, color: iconColor, size: 24),
        ],
      ),
    );
  }
}
