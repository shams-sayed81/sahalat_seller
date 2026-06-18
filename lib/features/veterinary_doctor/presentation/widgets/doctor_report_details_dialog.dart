import 'package:flutter/material.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_report.dart';

class DoctorReportDetailsDialog extends StatelessWidget {
  final DoctorReport report;

  const DoctorReportDetailsDialog({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 550),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Styled Medical Prescription Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                decoration: const BoxDecoration(
                  color: Color(0xFF0D9488),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'تقرير طبي واستشارة علاجية',
                          style: TextStyle(
                            fontFamily: 'Cairo',
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          report.id,
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 10,
                            color: Color(0xFFCCFBF1),
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              // Content Body
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Patient Grid Info
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        childAspectRatio: 3.5,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        children: [
                          _buildGridItem('اسم الحيوان:', report.patientName),
                          _buildGridItem('النوع / الفصيلة:', '${report.species} (${report.breed})'),
                          _buildGridItem('العمر المقدر:', report.age),
                          _buildGridItem('تاريخ الفحص:', '${report.date.year}/${report.date.month}/${report.date.day}'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Symptoms Block
                    _buildSectionHeader(Icons.report_problem_outlined, 'الأعراض المرضية المرصودة'),
                    const SizedBox(height: 6),
                    Text(
                      report.symptoms,
                      style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF334155), height: 1.5),
                    ),
                    const SizedBox(height: 16),

                    // Diagnosis Block
                    _buildSectionHeader(Icons.search_rounded, 'التشخيص الطبي النهائي'),
                    const SizedBox(height: 6),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF7ED),
                        border: Border.all(color: const Color(0xFFFFEDD5)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        report.diagnosis,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Color(0xFFEA580C),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Treatment Block
                    _buildSectionHeader(Icons.healing_outlined, 'الخطة العلاجية والتعليمات'),
                    const SizedBox(height: 6),
                    Text(
                      report.treatment,
                      style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF334155), height: 1.5),
                    ),
                    const SizedBox(height: 16),

                    // Medications Prescribed
                    _buildSectionHeader(Icons.medication_outlined, 'الأدوات الطبية والأدوية الموصوفة'),
                    const SizedBox(height: 8),
                    if (report.medications.isEmpty)
                      const Text('لا توجد أدوية موصوفة.', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey))
                    else
                      Column(
                        children: report.medications.map((med) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            children: [
                              const Icon(Icons.check_circle_outline, color: Color(0xFF0D9488), size: 16),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  med,
                                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF334155), fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          ),
                        )).toList(),
                      ),
                    const SizedBox(height: 20),
                    const Divider(color: Color(0xFFE2E8F0)),
                    const SizedBox(height: 12),

                    // Doctor details and next visit
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (report.nextVisitDate != null)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('موعد المراجعة القادمة:', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey)),
                              const SizedBox(height: 2),
                              Text(
                                '${report.nextVisitDate!.year}/${report.nextVisitDate!.month}/${report.nextVisitDate!.day}',
                                style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF0F172A), fontWeight: FontWeight.bold),
                              ),
                            ],
                          )
                        else
                          const SizedBox.shrink(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text('الطبيب المعالج:', style: TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey)),
                            const SizedBox(height: 2),
                            Text(
                              report.doctorName,
                              style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF0F172A), fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Print action and close buttons
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: const BoxDecoration(
                  color: Color(0xFFF8FAFC),
                  border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('إغلاق', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey)),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: () {
                        // Print simulation
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('جاري إرسال التقرير الطبي للطابعة...', style: TextStyle(fontFamily: 'Cairo')),
                            backgroundColor: Color(0xFF0D9488),
                          ),
                        );
                      },
                      icon: const Icon(Icons.print_rounded, size: 16),
                      label: const Text('طباعة التقرير / PDF', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D9488),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGridItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 10, color: Colors.grey)),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Color(0xFF1E293B), fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF0D9488)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.bold,
            fontSize: 12,
            color: Color(0xFF1E293B),
          ),
        ),
      ],
    );
  }
}
