import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/features/veterinary_clinic/domain/entities/vet_appointment.dart';

class VetAppointmentCard extends StatelessWidget {
  final VetAppointment appointment;
  final VoidCallback? onConfirm;
  final VoidCallback? onStart;
  final VoidCallback? onEnd;

  const VetAppointmentCard({
    super.key,
    required this.appointment,
    this.onConfirm,
    this.onStart,
    this.onEnd,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEmergency = appointment.isEmergency || appointment.appointmentType == 'طوارئ';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isEmergency ? const Color(0xFFFEF2F2) : Colors.white,
        border: Border.all(
          color: isEmergency ? const Color(0xFFFCA5A5) : AppColors.border,
          width: isEmergency ? 1.5 : 1.0,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Time panel on the left (RTL means left side is start or end? Let's keep it consistent)
            Container(
              width: 80,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: isEmergency ? const Color(0xFFFEE2E2) : const Color(0xFFF8FAFC),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(11),
                  bottomLeft: Radius.circular(11),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    appointment.time,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: isEmergency ? const Color(0xFFDC2626) : const Color(0xFF4F46E5),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    appointment.durationLabel,
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 10,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const VerticalDivider(width: 1, color: AppColors.border),
            // Details panel on the right
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row 1: Patient Name, Animal icon, Badges
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.pets_rounded, // or custom camel emoji/icon
                              color: Color(0xFFD97706),
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              appointment.patientName,
                              style: const TextStyle(
                                fontFamily: 'Cairo',
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${appointment.animalType} • ${appointment.appointmentType}',
                              style: TextStyle(
                                fontFamily: 'Cairo',
                                fontSize: 11,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                        _buildStatusBadge(),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Row 2: Owner name and phone
                    Row(
                      children: [
                        const Icon(Icons.person_outline_rounded, size: 14, color: Colors.grey),
                        const SizedBox(width: 6),
                        Text(
                          appointment.ownerName,
                          style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.black87),
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.phone_enabled_outlined, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          appointment.ownerPhone,
                          style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // Row 3: Assigned doctor
                    Row(
                      children: [
                        const Icon(Icons.medical_services_outlined, size: 14, color: Colors.grey),
                        const SizedBox(width: 6),
                        Text(
                          appointment.doctorName,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 12,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    if (appointment.notes.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      // Row 4: Notes
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: isEmergency ? const Color(0xFFFEF2F2) : const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: isEmergency ? const Color(0xFFFECACA) : const Color(0xFFF1F5F9),
                          ),
                        ),
                        child: Text(
                          appointment.notes,
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 11,
                            color: isEmergency ? const Color(0xFF991B1B) : Colors.black87,
                          ),
                        ),
                      ),
                    ],
                    // Action Buttons (if active/scheduled)
                    if (appointment.status != 'مكتمل') ...[
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: _buildActions(context),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge() {
    Color bg;
    Color fg;
    String text = appointment.status;

    switch (appointment.status) {
      case 'طوارئ':
      case 'جاري الفحص':
        bg = const Color(0xFFFEF3C7);
        fg = const Color(0xFFD97706);
        text = 'جاري الفحص';
        break;
      case 'مجدول':
        bg = const Color(0xFFEFF6FF);
        fg = const Color(0xFF3B82F6);
        break;
      case 'مؤكد':
        bg = const Color(0xFFECFDF5);
        fg = const Color(0xFF10B981);
        break;
      case 'مكتمل':
        bg = const Color(0xFFF1F5F9);
        fg = const Color(0xFF64748B);
        break;
      default:
        bg = const Color(0xFFEFF6FF);
        fg = const Color(0xFF3B82F6);
    }

    if (appointment.isEmergency && appointment.status != 'مكتمل') {
      bg = const Color(0xFFFEE2E2);
      fg = const Color(0xFFEF4444);
      text = 'طوارئ';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontWeight: FontWeight.bold,
          fontSize: 11,
          color: fg,
        ),
      ),
    );
  }

  List<Widget> _buildActions(BuildContext context) {
    if (appointment.status == 'جاري الفحص') {
      return [
        ElevatedButton(
          onPressed: onEnd,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF10B981),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Text(
            'إنهاء الفحص',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ),
      ];
    } else if (appointment.status == 'مجدول') {
      return [
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.border),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            foregroundColor: Colors.black87,
          ),
          child: const Text(
            'تعديل',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 11),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: onConfirm,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6366F1),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Text(
            'تأكيد الموعد',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ),
        if (appointment.isEmergency) ...[
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: onStart,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: const Text(
              'بدء الفحص العاجل',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ];
    } else if (appointment.status == 'مؤكد') {
      return [
        ElevatedButton(
          onPressed: onStart,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6366F1),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Text(
            'بدء الفحص',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ),
      ];
    }
    return [];
  }
}
