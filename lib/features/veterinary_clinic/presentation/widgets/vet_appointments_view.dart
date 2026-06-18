import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/veterinary_clinic/domain/entities/vet_appointment.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/cubit/vet_appointments_cubit.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/cubit/vet_appointments_state.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_employee_cubit.dart';
import 'vet_appointment_card.dart';
import 'vet_booking_dialog.dart';

class VetAppointmentsView extends StatelessWidget {
  const VetAppointmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VetAppointmentsCubit, VetAppointmentsState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: AppLoader());
        }

        final List<String> doctorNames = context
            .read<SharedEmployeeCubit>()
            .state
            .employees
            .where((emp) => emp.roleId == 'veterinaryDoctor')
            .map((emp) => emp.name)
            .toList();

        if (doctorNames.isEmpty) {
          doctorNames.add('د. خالد الغامدي');
          doctorNames.add('د. سارة العتيبي');
        }

        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Row
              _buildHeader(context, doctorNames),
              AppSpacing.v24,
              // Split Content Layout
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Left Side: Filter Chips & Scrollable List
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildFilterChips(context, state.activeStatusFilter),
                          AppSpacing.v16,
                          Expanded(
                            child: _buildAppointmentsList(context, state.filteredAppointments),
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.h24,
                    // Right Side: Calendar & Selection stats
                    SizedBox(
                      width: 300,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildCalendarCard(context, state.selectedDate),
                          AppSpacing.v16,
                          _buildSelectedDateInfo(state.selectedDate, state.filteredAppointments.length),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context, List<String> doctors) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'إدارة المواعيد',
              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 24),
            ),
            AppSpacing.v4,
            Text(
              'تقويم متكامل لحجز ومتابعة المواعيد والزيارات اليومية',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey[600]),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {
            showDialog(
              context: context,
              builder: (dialogCtx) => VetBookingDialog(
                doctors: doctors,
                onSave: (newAppt) {
                  context.read<VetAppointmentsCubit>().addAppointment(newAppt);
                },
              ),
            );
          },
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('حجز موعد جديد'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0F172A),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChips(BuildContext context, String currentFilter) {
    final filters = const ['الكل', 'مجدول', 'مؤكد', 'جاري', 'مكتمل'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: filters.map((f) {
          final isSelected = currentFilter == f;
          return Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: ChoiceChip(
              label: Text(
                f,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
              selected: isSelected,
              onSelected: (val) {
                if (val) {
                  context.read<VetAppointmentsCubit>().setStatusFilter(f);
                }
              },
              selectedColor: const Color(0xFF6366F1),
              backgroundColor: const Color(0xFFF1F5F9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: BorderSide(
                  color: isSelected ? const Color(0xFF6366F1) : AppColors.border,
                ),
              ),
              showCheckmark: false,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAppointmentsList(BuildContext context, List<VetAppointment> list) {
    if (list.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event_busy_rounded, size: 48, color: Colors.grey[400]),
            AppSpacing.v12,
            const Text(
              'لا يوجد مواعيد في هذا اليوم تطابق التصفية.',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final apt = list[index];
        return VetAppointmentCard(
          appointment: apt,
          onConfirm: () => context.read<VetAppointmentsCubit>().confirmAppointment(apt.id),
          onStart: () => context.read<VetAppointmentsCubit>().startAppointment(apt.id),
          onEnd: () => context.read<VetAppointmentsCubit>().endAppointment(apt.id),
        );
      },
    );
  }

  Widget _buildCalendarCard(BuildContext context, DateTime selectedDate) {
    // We will build a basic calendar widget showing June 2026
    // Header with June 2026 navigation
    // Grid of days
    final daysOfWeek = const ['السبت', 'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة'];

    // For June 2026: starts on Monday (June 1).
    // Saturday=30 (May), Sunday=31 (May).
    // Let's create a simple list of days. June has 30 days.
    // Monday June 1 is index 2 if Saturday is index 0.
    // Prefix padding days (May 30, May 31 are shown in gray, or we can use empty spaces)
    // Sunday June 1 starts. Wait, June 1, 2026 is Monday.
    // Sunday is index 1. Saturday is index 0. Monday is index 2.
    // In mockup calendar:
    // row 1: 31(May), 1, 2, 3, 4, 5, 6
    // row 2: 7, 8, 9, 10, 11, 12, 13
    // row 3: 14, 15, 16, 17, 18, 19, 20
    // row 4: 21, 22, 23, 24, 25, 26, 27
    // row 5: 28, 29, 30
    // Let's make it match the grid from second screenshot:
    // Header: Sa Fr Th We Tu Mo Su (RTL order: Sunday is on the far right in Arabic calendars sometimes, or Saturday on far left. Let's look at mockup:
    // Row header: Sa Fr Th We Tu Mo Su (Saturday to Sunday)
    // Row 1: 6, 5, 4, 3, 2, 1, 31(May)
    // Row 2: 13, 12, 11, 10, 9, 8, 7
    // Row 3: 20, 19, 18, 17, 16, 15, 14
    // Row 4: 27, 26, 25, 24, 23, 22, 21
    // Row 5: 4, 3, 2, 1, 30, 29, 28 (July 1-4, June 28-30)
    // Let's implement this grid statically or dynamically to match June 2026!
    
    final gridDays = [
      // Row 1
      6, 5, 4, 3, 2, 1, null,
      // Row 2
      13, 12, 11, 10, 9, 8, 7,
      // Row 3
      20, 19, 18, 17, 16, 15, 14,
      // Row 4
      27, 26, 25, 24, 23, 22, 21,
      // Row 5
      null, null, null, null, 30, 29, 28
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Month navigation
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left_rounded, size: 20),
                onPressed: () {},
              ),
              const Text(
                'يونيو 2026',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right_rounded, size: 20),
                onPressed: () {},
              ),
            ],
          ),
          AppSpacing.v12,
          // Days Headers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: daysOfWeek.map((day) => Text(
              day.substring(0, 1),
              style: TextStyle(fontFamily: 'Cairo', fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey[600]),
            )).toList(),
          ),
          AppSpacing.v8,
          // Days Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: gridDays.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              childAspectRatio: 1.0,
            ),
            itemBuilder: (context, index) {
              final day = gridDays[index];
              if (day == null) {
                return const SizedBox.shrink();
              }

              final bool isSelected = day == selectedDate.day;

              return InkWell(
                onTap: () {
                  context.read<VetAppointmentsCubit>().selectDate(DateTime(2026, 6, day));
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF6366F1) : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected ? const Color(0xFF6366F1) : Colors.transparent,
                    ),
                  ),
                  child: Text(
                    day.toString(),
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 12,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedDateInfo(DateTime date, int count) {
    // "الأحد، 7 يونيو 2026 - 4 موعد في هذا اليوم"
    final daysArabic = const ['الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'];
    final weekdayStr = daysArabic[date.weekday - 1];
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        border: Border.all(color: const Color(0xFFBFDBFE)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'التاريخ المختار:',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Color(0xFF1E40AF)),
          ),
          AppSpacing.v4,
          Text(
            '$weekdayStr، ${date.day} يونيو 2026',
            style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1E40AF)),
          ),
          const SizedBox(height: 6),
          Text(
            '$count موعد في هذا اليوم',
            style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF1E40AF)),
          ),
        ],
      ),
    );
  }
}
