import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/mobile_clinic/domain/entities/mobile_clinic_appointment.dart';
import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_appointment_cubit.dart';
import 'package:sahalat/features/mobile_clinic/presentation/cubit/clinic_appointment_state.dart';

class ClinicAppointmentManagementView extends StatefulWidget {
  const ClinicAppointmentManagementView({super.key});

  @override
  State<ClinicAppointmentManagementView> createState() =>
      _ClinicAppointmentManagementViewState();
}

class _ClinicAppointmentManagementViewState
    extends State<ClinicAppointmentManagementView> {
  DateTime _selectedDay = DateTime.now();
  DateTime _currentMonth = DateTime.now();

  static const Color brandPrimary = Color(0xFF0D9488);
  static const Color bgPage = Color(0xFFF8FAFC);

  // ── helpers ──────────────────────────────────────────────────────────────

  Color _priorityColor(String p) {
    switch (p) {
      case 'عاجل':
        return Colors.red;
      case 'عادي':
        return Colors.blue;
      case 'روتيني':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'في الطريق':
        return const Color(0xFFEA580C);
      case 'مؤكد':
        return const Color(0xFF0D9488);
      case 'مجدول':
        return Colors.blueGrey;
      case 'مكتمل':
        return Colors.green;
      default:
        return Colors.blue;
    }
  }

  // ── build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClinicAppointmentCubit, ClinicAppointmentState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(
              child: CircularProgressIndicator(color: brandPrimary));
        }

        final screenWidth = MediaQuery.of(context).size.width;
        final isWide = screenWidth >= 1050;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Header ───────────────────────────────────────────────────
            _buildHeader(context),
            // ── Body ─────────────────────────────────────────────────────
            Expanded(
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // left: timeline list
                        Expanded(child: _buildTimelinePanel(context, state)),
                        // right: calendar sidebar
                        _buildCalendarSidebar(context, state),
                      ],
                    )
                  : Column(
                      children: [
                        _buildCalendarSidebar(context, state),
                        Expanded(child: _buildTimelinePanel(context, state)),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }

  // ── Header ────────────────────────────────────────────────────────────────

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
      color: Colors.white,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'الجدول الزمني للزيارات',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'تنظيم وجدولة الزيارات الميدانية',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 13,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: () => _showBookTripDialog(context),
            icon: const Icon(Icons.add, size: 18, color: Colors.white),
            label: const Text(
              'جدولة زيارة جديدة',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: brandPrimary,
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }

  // ── Timeline Panel ────────────────────────────────────────────────────────

  Widget _buildTimelinePanel(
      BuildContext context, ClinicAppointmentState state) {
    // (appointments are displayed in filtered order)

    return Container(
      color: bgPage,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── filter / search bar ──
          _buildSearchFilterBar(context, state),
          // ── list ──
          Expanded(
            child: state.filteredAppointments.isEmpty
                ? const Center(
                    child: Text(
                      'لا توجد زيارات مطابقة للتصفية الحالية.',
                      style: TextStyle(
                          fontFamily: 'Cairo', fontSize: 14, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                    physics: const BouncingScrollPhysics(),
                    itemCount: state.filteredAppointments.length + 1,
                    itemBuilder: (ctx, i) {
                      if (i == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            'جدول الزيارات',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        );
                      }
                      final appt = state.filteredAppointments[i - 1];
                      final isLast = i == state.filteredAppointments.length;
                      return _buildTimelineCard(context, appt, isLast);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // ── Search + Filters bar ──────────────────────────────────────────────────

  Widget _buildSearchFilterBar(
      BuildContext context, ClinicAppointmentState state) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          TextField(
            onChanged: (v) =>
                context.read<ClinicAppointmentCubit>().searchAppointments(v),
            style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
            decoration: InputDecoration(
              prefixIcon:
                  const Icon(Icons.search, color: Colors.grey, size: 20),
              hintText: 'البحث باسم المربي أو المزرعة أو المنطقة...',
              hintStyle: const TextStyle(
                  fontFamily: 'Cairo', fontSize: 13, color: Colors.grey),
              filled: true,
              fillColor: const Color(0xFFF8FAFC),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                      const BorderSide(color: Color(0xFFE2E8F0))),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                      const BorderSide(color: Color(0xFFE2E8F0))),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                      const BorderSide(color: brandPrimary, width: 1.5)),
            ),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ..._filterChips(
                  context,
                  label: 'الحالة:',
                  options: ['الكل', 'مجدول', 'مؤكد', 'في الطريق', 'مكتمل'],
                  selected: state.selectedStatusFilter,
                  onSelect: (v) =>
                      context.read<ClinicAppointmentCubit>().filterByStatus(v),
                ),
                const SizedBox(width: 16),
                ..._filterChips(
                  context,
                  label: 'الأولوية:',
                  options: ['الكل', 'عاجل', 'عادي', 'روتيني'],
                  selected: state.selectedPriorityFilter,
                  onSelect: (v) => context
                      .read<ClinicAppointmentCubit>()
                      .filterByPriority(v),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _filterChips(
    BuildContext context, {
    required String label,
    required List<String> options,
    required String selected,
    required void Function(String) onSelect,
  }) {
    return [
      Text(label,
          style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey)),
      const SizedBox(width: 6),
      ...options.map((opt) {
        final isSel = selected == opt;
        return Padding(
          padding: const EdgeInsets.only(left: 6),
          child: ChoiceChip(
            label: Text(opt,
                style: const TextStyle(fontFamily: 'Cairo', fontSize: 11)),
            selected: isSel,
            onSelected: (s) {
              if (s) onSelect(opt);
            },
            selectedColor: brandPrimary,
            labelStyle: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              color: isSel ? Colors.white : Colors.black87,
            ),
            backgroundColor: const Color(0xFFF1F5F9),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            showCheckmark: false,
          ),
        );
      }),
    ];
  }

  // ── Timeline Card ─────────────────────────────────────────────────────────

  Widget _buildTimelineCard(
    BuildContext context,
    MobileClinicAppointment appt,
    bool isLast,
  ) {
    final pColor = _priorityColor(appt.priority);
    final sColor = _statusColor(appt.status);
    final isUrgent = appt.priority == 'عاجل';
    final isOnRoute = appt.status == 'في الطريق';

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── time column ──
          SizedBox(
            width: 60,
            child: Column(
              children: [
                const SizedBox(height: 20),
                Text(
                  appt.time,
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: isUrgent ? Colors.red.shade700 : const Color(0xFF0F172A),
                  ),
                ),
                Text(
                  '${appt.durationMinutes} دقيقة',
                  style: const TextStyle(
                      fontFamily: 'Cairo', fontSize: 10, color: Colors.grey),
                ),
              ],
            ),
          ),

          // ── timeline line + dot ──
          Column(
            children: [
              const SizedBox(height: 18),
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: isUrgent ? Colors.red : brandPrimary,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: (isUrgent ? Colors.red : brandPrimary)
                          .withValues(alpha: 0.3),
                      blurRadius: 4,
                    )
                  ],
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: const Color(0xFFE2E8F0),
                  ),
                ),
            ],
          ),

          const SizedBox(width: 12),

          // ── card ──
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: isUrgent
                    ? const Color(0xFFFFF5F5)
                    : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isUrgent
                      ? Colors.red.withValues(alpha: 0.35)
                      : isOnRoute
                          ? Colors.orange.withValues(alpha: 0.35)
                          : const Color(0xFFE2E8F0),
                  width: (isUrgent || isOnRoute) ? 1.5 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ── card top ──
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── camel icon ──
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: isUrgent
                                ? Colors.red.withValues(alpha: 0.1)
                                : const Color(0xFFECFDF9),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.pets_rounded,
                            color: isUrgent ? Colors.red : brandPrimary,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // ── title + badges ──
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${appt.farmName} - ${appt.clientName}',
                                      style: TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: isUrgent
                                            ? Colors.red.shade800
                                            : const Color(0xFF0F172A),
                                      ),
                                    ),
                                  ),
                                  // priority badge
                                  _buildBadge(appt.priority, pColor),
                                  const SizedBox(width: 5),
                                  // status badge
                                  _buildBadge(appt.status, sColor),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                appt.id,
                                style: const TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 11,
                                    color: Colors.grey),
                              ),
                              const SizedBox(height: 8),

                              // ── param chips row ──
                              Wrap(
                                spacing: 14,
                                runSpacing: 4,
                                children: [
                                  _paramChip(Icons.location_on_outlined,
                                      appt.locationArea),
                                  _paramChip(Icons.directions_car_outlined,
                                      '${appt.distanceKm.toInt()} كم'),
                                  _paramChip(Icons.pets_outlined,
                                      'إلى ${appt.animalCount} حيوان'),
                                  _paramChip(Icons.payments_outlined,
                                      '${appt.price.toStringAsFixed(2)} ريال'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ── divider ──
                  const Divider(height: 1, color: Color(0xFFEEF2F7)),

                  // ── address + services ──
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _infoRow(Icons.pin_drop_outlined,
                            appt.locationAddress),
                        const SizedBox(height: 5),
                        _infoRow(
                          Icons.medical_services_outlined,
                          'الخدمات: ${appt.services.join('، ')}',
                          bold: true,
                        ),
                        if (appt.notes.isNotEmpty) ...[
                          const SizedBox(height: 5),
                          _infoRow(
                            Icons.notes_rounded,
                            'ملاحظات: ${appt.notes}',
                            color: Colors.redAccent,
                          ),
                        ],
                      ],
                    ),
                  ),

                  // ── action buttons ──
                  if (appt.status != 'مكتمل') ...[
                    const Divider(height: 1, color: Color(0xFFEEF2F7)),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // open map
                          _actionOutlined(
                            icon: Icons.map_outlined,
                            label: 'الموقع',
                            color: brandPrimary,
                            onTap: () => ScaffoldMessenger.of(context)
                                .showSnackBar(SnackBar(
                              content:
                                  Text('جاري فتح موقع ${appt.farmName}...'),
                              backgroundColor: brandPrimary,
                            )),
                          ),
                          const SizedBox(width: 8),

                          // edit
                          _actionOutlined(
                            icon: Icons.edit_outlined,
                            label: 'تعديل',
                            color: Colors.blueGrey,
                            onTap: () => ScaffoldMessenger.of(context)
                                .showSnackBar(const SnackBar(
                              content: Text('تعديل الموعد'),
                              backgroundColor: Colors.blueGrey,
                            )),
                          ),
                          const SizedBox(width: 8),

                          if (appt.status == 'مجدول')
                            _actionFilled(
                              label: 'تأكيد',
                              color: brandPrimary,
                              onTap: () {
                                context
                                    .read<ClinicAppointmentCubit>()
                                    .confirmVisit(appt.id);
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(const SnackBar(
                                  content: Text('تم تأكيد الموعد!'),
                                  backgroundColor: brandPrimary,
                                ));
                              },
                            ),

                          if (appt.status == 'مؤكد')
                            _actionFilled(
                              label: 'بدء التوجه',
                              color: const Color(0xFF0F172A),
                              onTap: () {
                                context
                                    .read<ClinicAppointmentCubit>()
                                    .startRouting(appt.id);
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(const SnackBar(
                                  content: Text('بدء التوجه للمزرعة!'),
                                  backgroundColor: Colors.black87,
                                ));
                              },
                            ),

                          if (appt.status == 'في الطريق') ...[
                            // "في الطريق" badge styled button
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color:
                                    Colors.orange.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(7),
                                border: Border.all(
                                    color: Colors.orange.withValues(
                                        alpha: 0.4)),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.navigation_rounded,
                                      size: 14, color: Colors.orange),
                                  SizedBox(width: 5),
                                  Text('في الطريق',
                                      style: TextStyle(
                                          fontFamily: 'Cairo',
                                          fontSize: 11,
                                          color: Colors.orange,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            _actionFilled(
                              label: 'بدء الفحص',
                              color: Colors.purple,
                              onTap: () {
                                context
                                    .read<ClinicAppointmentCubit>()
                                    .startExam(appt.id);
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(const SnackBar(
                                  content: Text('تم إنهاء الزيارة!'),
                                  backgroundColor: Colors.purple,
                                ));
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ] else ...[
                    // completed footer
                    Container(
                      alignment: AlignmentDirectional.centerEnd,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.check_circle_rounded,
                              color: Colors.green, size: 16),
                          SizedBox(width: 5),
                          Text(
                            'مكتملة',
                            style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 12,
                                color: Colors.green,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Calendar Sidebar ──────────────────────────────────────────────────────

  Widget _buildCalendarSidebar(
      BuildContext context, ClinicAppointmentState state) {
    return Container(
      width: 280,
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'التقويم',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 14),
            _buildMiniCalendar(state),
            const SizedBox(height: 20),
            _buildSelectedDayInfo(state),
          ],
        ),
      ),
    );
  }

  // ── Mini Calendar ─────────────────────────────────────────────────────────

  Widget _buildMiniCalendar(ClinicAppointmentState state) {
    final firstDay = DateTime(_currentMonth.year, _currentMonth.month, 1);
    final daysInMonth =
        DateTime(_currentMonth.year, _currentMonth.month + 1, 0).day;
    final startWeekday = firstDay.weekday % 7; // 0=Sun

    final monthNames = [
      '', 'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE2E8F0)),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          // Month navigation
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => setState(() {
                  _currentMonth = DateTime(
                      _currentMonth.year, _currentMonth.month - 1);
                }),
                child: const Icon(Icons.chevron_left,
                    size: 20, color: Colors.grey),
              ),
              Text(
                '${monthNames[_currentMonth.month]} ${_currentMonth.year}',
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Color(0xFF0F172A),
                ),
              ),
              GestureDetector(
                onTap: () => setState(() {
                  _currentMonth = DateTime(
                      _currentMonth.year, _currentMonth.month + 1);
                }),
                child: const Icon(Icons.chevron_right,
                    size: 20, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Day headers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa']
                .map((d) => SizedBox(
                      width: 28,
                      child: Text(
                        d,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    ))
                .toList(),
          ),
          const SizedBox(height: 6),

          // Grid of days
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: startWeekday + daysInMonth,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
            ),
            itemBuilder: (ctx, i) {
              if (i < startWeekday) return const SizedBox();
              final day = i - startWeekday + 1;
              final date = DateTime(
                  _currentMonth.year, _currentMonth.month, day);
              final isToday = _isSameDay(date, DateTime.now());
              final isSelected = _isSameDay(date, _selectedDay);

              return GestureDetector(
                onTap: () => setState(() => _selectedDay = date),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? brandPrimary
                        : isToday
                            ? const Color(0xFFECFDF9)
                            : Colors.transparent,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$day',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12,
                      fontWeight: (isSelected || isToday)
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: isSelected
                          ? Colors.white
                          : isToday
                              ? brandPrimary
                              : const Color(0xFF374151),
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

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  // ── Selected Day Info ─────────────────────────────────────────────────────

  Widget _buildSelectedDayInfo(ClinicAppointmentState state) {
    final dayNames = [
      '', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت',
      'الأحد'
    ];
    final monthNamesAr = [
      '', 'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];

    final apptCount = state.appointments.length;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'التاريخ المختار:',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${dayNames[_selectedDay.weekday]}، ${_selectedDay.day} ${monthNamesAr[_selectedDay.month]} ${_selectedDay.year}',
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.calendar_today_rounded,
                  size: 14, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                '$apptCount زيارة في هذا اليوم',
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Small Helpers ─────────────────────────────────────────────────────────

  Widget _buildBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _paramChip(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: Colors.grey),
        const SizedBox(width: 3),
        Text(
          text,
          style: const TextStyle(
              fontFamily: 'Cairo', fontSize: 11, color: Colors.black54),
        ),
      ],
    );
  }

  Widget _infoRow(IconData icon, String text,
      {bool bold = false, Color? color}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: Colors.grey),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 12,
              color: color ?? Colors.black87,
              fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }

  Widget _actionOutlined({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 14, color: color),
      label: Text(label,
          style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.bold)),
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: color.withValues(alpha: 0.5)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
      ),
    );
  }

  Widget _actionFilled({
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
        elevation: 0,
      ),
      child: Text(label,
          style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 11,
              color: Colors.white,
              fontWeight: FontWeight.bold)),
    );
  }

  // ── Book Trip Dialog ──────────────────────────────────────────────────────

  void _showBookTripDialog(BuildContext context) {
    final nameController = TextEditingController();
    final farmController = TextEditingController();
    final timeController = TextEditingController(text: '12:00');
    final addressController = TextEditingController();
    final distanceController = TextEditingController(text: '30');
    final animalsController = TextEditingController(text: '10');
    final priceController = TextEditingController(text: '1500');
    final notesController = TextEditingController();
    String area = 'الخرج';
    String priority = 'عادي';
    List<String> selectedServices = ['فحص سريري'];

    showDialog(
      context: context,
      builder: (dialCtx) {
        return StatefulBuilder(
          builder: (innerCtx, setDialogState) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: AlertDialog(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                title: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: brandPrimary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.add_road_rounded,
                          color: brandPrimary, size: 20),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'جدولة زيارة جديدة',
                      style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    ),
                  ],
                ),
                content: SizedBox(
                  width: 520,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _dialogField(nameController, 'اسم المربي / العميل'),
                        const SizedBox(height: 12),
                        _dialogField(farmController, 'اسم المزرعة'),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                                child: _dialogField(
                                    timeController, 'وقت الزيارة')),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: priority,
                                items: const [
                                  DropdownMenuItem(
                                      value: 'عاجل',
                                      child: Text('عاجل',
                                          style: TextStyle(
                                              fontFamily: 'Cairo'))),
                                  DropdownMenuItem(
                                      value: 'عادي',
                                      child: Text('عادي',
                                          style: TextStyle(
                                              fontFamily: 'Cairo'))),
                                  DropdownMenuItem(
                                      value: 'روتيني',
                                      child: Text('روتيني',
                                          style: TextStyle(
                                              fontFamily: 'Cairo'))),
                                ],
                                onChanged: (val) =>
                                    setDialogState(() => priority = val!),
                                decoration: const InputDecoration(
                                  labelText: 'الأولوية',
                                  labelStyle: TextStyle(
                                      fontFamily: 'Cairo', fontSize: 13),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: area,
                                items: const [
                                  DropdownMenuItem(
                                      value: 'الخرج',
                                      child: Text('الخرج',
                                          style: TextStyle(
                                              fontFamily: 'Cairo'))),
                                  DropdownMenuItem(
                                      value: 'شمال الرياض',
                                      child: Text('شمال الرياض',
                                          style: TextStyle(
                                              fontFamily: 'Cairo'))),
                                  DropdownMenuItem(
                                      value: 'الدرعية',
                                      child: Text('الدرعية',
                                          style: TextStyle(
                                              fontFamily: 'Cairo'))),
                                  DropdownMenuItem(
                                      value: 'المزاحمية',
                                      child: Text('المزاحمية',
                                          style: TextStyle(
                                              fontFamily: 'Cairo'))),
                                ],
                                onChanged: (val) =>
                                    setDialogState(() => area = val!),
                                decoration: const InputDecoration(
                                  labelText: 'المنطقة',
                                  labelStyle: TextStyle(
                                      fontFamily: 'Cairo', fontSize: 13),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                                child: _dialogField(
                                    distanceController, 'المسافة (كم)',
                                    isNumber: true)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                                child: _dialogField(
                                    animalsController, 'عدد الحيوانات',
                                    isNumber: true)),
                            const SizedBox(width: 12),
                            Expanded(
                                child: _dialogField(
                                    priceController, 'تكلفة الزيارة (ريال)',
                                    isNumber: true)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _dialogField(
                            addressController, 'وصف العنوان بالتفصيل'),
                        const SizedBox(height: 12),
                        _dialogField(
                            notesController, 'ملاحظات طبية / إكلينيكية'),
                        const SizedBox(height: 16),
                        const Text(
                          'الخدمات المطلوبة:',
                          style: TextStyle(
                              fontFamily: 'Cairo',
                              fontWeight: FontWeight.bold,
                              fontSize: 13),
                        ),
                        const SizedBox(height: 4),
                        ...[
                          'فحص سريري',
                          'علاج طارئ',
                          'تطعيمات وقائية',
                          'تشخيص بالسونار',
                          'متابعة علاج',
                        ].map((srv) {
                          return CheckboxListTile(
                            dense: true,
                            title: Text(srv,
                                style: const TextStyle(
                                    fontFamily: 'Cairo', fontSize: 12)),
                            value: selectedServices.contains(srv),
                            activeColor: brandPrimary,
                            onChanged: (val) => setDialogState(() {
                              if (val == true) {
                                selectedServices.add(srv);
                              } else {
                                selectedServices.remove(srv);
                              }
                            }),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialCtx),
                    child: const Text('إلغاء',
                        style:
                            TextStyle(fontFamily: 'Cairo', color: Colors.grey)),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (nameController.text.isEmpty ||
                          farmController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('الرجاء إدخال اسم المربي والمزرعة!'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      final newAppt = MobileClinicAppointment(
                        id: 'PC-${DateTime.now().millisecondsSinceEpoch % 10000}',
                        clientName: nameController.text,
                        farmName: farmController.text,
                        time: timeController.text,
                        durationMinutes: 120,
                        distanceKm:
                            double.tryParse(distanceController.text) ?? 30,
                        animalCount:
                            int.tryParse(animalsController.text) ?? 10,
                        price: double.tryParse(priceController.text) ?? 1500,
                        locationArea: area,
                        locationAddress: addressController.text.isNotEmpty
                            ? addressController.text
                            : '$area، مزرعة العميل',
                        services: List.from(selectedServices),
                        notes: notesController.text,
                        priority: priority,
                        status: 'مجدول',
                      );
                      context
                          .read<ClinicAppointmentCubit>()
                          .addAppointment(newAppt);
                      Navigator.pop(dialCtx);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(
                            'تمت جدولة الزيارة للأستاذ ${newAppt.clientName}'),
                        backgroundColor: brandPrimary,
                      ));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brandPrimary,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: const Text('حفظ الزيارة',
                        style: TextStyle(
                            fontFamily: 'Cairo', color: Colors.white)),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _dialogField(TextEditingController controller, String label,
      {bool isNumber = false}) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
      decoration: InputDecoration(
        labelText: label,
        labelStyle:
            const TextStyle(fontFamily: 'Cairo', fontSize: 13),
      ),
    );
  }
}
