import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_patient.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_patients_cubit.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_patients_state.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_appointments_cubit.dart';
import 'doctor_patient_form_dialog.dart';
import 'doctor_booking_dialog.dart';

class DoctorPatientsView extends StatefulWidget {
  const DoctorPatientsView({super.key});

  @override
  State<DoctorPatientsView> createState() => _DoctorPatientsViewState();
}

class _DoctorPatientsViewState extends State<DoctorPatientsView> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Top Header Row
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
                      'إدارة المرضى',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'سجل شامل لجميع المرضى مع معلوماتهم الطبية',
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
                    builder: (diagCtx) => DoctorPatientFormDialog(
                      onSave: (newPatient) {
                        context.read<DoctorPatientsCubit>().addPatient(newPatient);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('تمت إضافة المريض بنجاح!', style: TextStyle(fontFamily: 'Cairo')),
                            backgroundColor: Color(0xFF0D9488),
                          ),
                        );
                      },
                    ),
                  );
                },
                icon: const Icon(Icons.add, size: 16),
                label: const Text(
                  'إضافة مريض جديد',
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F172A), // Black matching the screenshot
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
        ),

        // Search & Filter Row
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          color: Colors.white,
          child: Row(
            children: [
              SizedBox(
                width: 150,
                child: BlocBuilder<DoctorPatientsCubit, DoctorPatientsState>(
                  builder: (context, state) {
                    return DropdownButtonFormField<String>(
                      initialValue: state.filterType,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                      onChanged: (val) {
                        if (val != null) {
                          context.read<DoctorPatientsCubit>().filterPatients(val);
                        }
                      },
                      items: const [
                        DropdownMenuItem(value: 'الكل', child: Text('جميع المرضى', style: TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                        DropdownMenuItem(value: 'مؤمن', child: Text('مؤمن', style: TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                        DropdownMenuItem(value: 'غير مؤمن', child: Text('غير مؤمن', style: TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (val) {
                    context.read<DoctorPatientsCubit>().searchPatients(val);
                  },
                  decoration: InputDecoration(
                    hintText: 'البحث بالاسم، رقم الملف، أو رقم الجوال...',
                    hintStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey),
                    prefixIcon: const Icon(Icons.search_rounded, color: Colors.grey),
                    suffixIcon: _searchCtrl.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 16),
                            onPressed: () {
                              _searchCtrl.clear();
                              context.read<DoctorPatientsCubit>().searchPatients('');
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

        // Grid Area of cards
        Expanded(
          child: Container(
            color: const Color(0xFFF8FAFC),
            padding: const EdgeInsets.all(24),
            child: BlocBuilder<DoctorPatientsCubit, DoctorPatientsState>(
              builder: (context, state) {
                final list = state.filteredPatients;
                if (list.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.people_outline_rounded, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        const Text(
                          'لا يوجد مرضى مطابقين للبحث حالياً.',
                          style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                // Responsive grid
                final screenWidth = MediaQuery.of(context).size.width;
                final crossAxisCount = screenWidth > 1150
                    ? 3
                    : screenWidth > 800
                        ? 2
                        : 1;

                return GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.15,
                  ),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final patient = list[index];
                    return _buildPatientCard(context, patient);
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPatientCard(BuildContext context, DoctorPatient patient) {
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
          // Name and badges row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      patient.name,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        _buildBadge(patient.id, const Color(0xFFF1F5F9), const Color(0xFF475569)),
                        const SizedBox(width: 8),
                        _buildBadge(patient.age, const Color(0xFFF1F5F9), const Color(0xFF475569)),
                        if (patient.isInsured) ...[
                          const SizedBox(width: 8),
                          _buildBadge('مؤمن', const Color(0xFF0F172A), Colors.white),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: Color(0xFFF1F5F9), height: 1),
          const SizedBox(height: 12),

          // Contact Details
          Row(
            children: [
              const Icon(Icons.phone_outlined, size: 14, color: Colors.grey),
              const SizedBox(width: 8),
              Text(patient.phone, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.email_outlined, size: 14, color: Colors.grey),
              const SizedBox(width: 8),
              Text(patient.email, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.water_drop_outlined, size: 14, color: Colors.redAccent),
              const SizedBox(width: 8),
              Text('فصيلة الدم: ${patient.bloodType}', style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Color(0xFF64748B))),
            ],
          ),

          // Warning pills if allergies exist
          if (patient.allergies.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.warning_amber_rounded, size: 12, color: Colors.redAccent),
                const SizedBox(width: 4),
                const Text('حساسية:', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.redAccent, fontWeight: FontWeight.bold)),
                const SizedBox(width: 4),
                Expanded(
                  child: Wrap(
                    spacing: 4,
                    children: patient.allergies
                        .map((a) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF2F2),
                                border: Border.all(color: const Color(0xFFFCA5A5)),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                a,
                                style: const TextStyle(fontFamily: 'Cairo', fontSize: 8, color: Color(0xFFEF4444), fontWeight: FontWeight.bold),
                              ),
                            ))
                        .toList(),
                  ),
                ),
              ],
            ),
          ],

          // Chronic diseases
          if (patient.chronicDiseases.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.favorite_border_rounded, size: 12, color: Colors.orange),
                const SizedBox(width: 4),
                const Text('أعراض مزمنة:', style: TextStyle(fontFamily: 'Cairo', fontSize: 9, color: Colors.orange, fontWeight: FontWeight.bold)),
                const SizedBox(width: 4),
                Expanded(
                  child: Wrap(
                    spacing: 4,
                    children: patient.chronicDiseases
                        .map((c) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF7ED),
                                border: Border.all(color: const Color(0xFFFED7AA)),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                c,
                                style: const TextStyle(fontFamily: 'Cairo', fontSize: 8, color: Color(0xFFEA580C), fontWeight: FontWeight.bold),
                              ),
                            ))
                        .toList(),
                  ),
                ),
              ],
            ),
          ],

          const Spacer(),
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (diagCtx) => DoctorBookingDialog(
                        initialPatientName: patient.name,
                        initialPatientPhone: patient.phone,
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
                  icon: const Icon(Icons.calendar_month_outlined, size: 14),
                  label: const Text('حجز موعد', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0F172A),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _showMedicalRecordDialog(context, patient),
                  icon: const Icon(Icons.folder_open_outlined, size: 14),
                  label: const Text('السجل الطبي', style: TextStyle(fontFamily: 'Cairo', fontSize: 11, fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F172A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                ),
              ),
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

  void _showMedicalRecordDialog(BuildContext context, DoctorPatient patient) {
    showDialog(
      context: context,
      builder: (diagCtx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.folder_open_outlined, color: Color(0xFF0D9488)),
            const SizedBox(width: 8),
            Text('السجل الطبي - ${patient.name}', style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('رقم الملف', patient.id),
            _buildDetailRow('العمر / الجنس', '${patient.age} / ${patient.gender}'),
            _buildDetailRow('رقم الهوية', patient.nationalId),
            _buildDetailRow('العنوان', '${patient.city}، ${patient.address}'),
            _buildDetailRow('فصيلة الدم', patient.bloodType),
            _buildDetailRow('جهة الاتصال الطارئة', '${patient.emergencyContactName} (${patient.emergencyContactRelation}) - ${patient.emergencyContactPhone}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(diagCtx).pop(),
            child: const Text('إغلاق', style: TextStyle(fontFamily: 'Cairo', fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String val) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label: ', style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12)),
          Expanded(child: Text(val, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12))),
        ],
      ),
    );
  }
}
