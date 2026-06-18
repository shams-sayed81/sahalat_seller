import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_reports_cubit.dart';
import 'package:sahalat/features/veterinary_doctor/presentation/cubit/doctor_reports_state.dart';
import 'doctor_report_card.dart';
import 'doctor_report_form_dialog.dart';
import 'doctor_report_details_dialog.dart';

class DoctorReportsView extends StatefulWidget {
  const DoctorReportsView({super.key});

  @override
  State<DoctorReportsView> createState() => _DoctorReportsViewState();
}

class _DoctorReportsViewState extends State<DoctorReportsView> {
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
        Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'التقارير الطبية والسجلات',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'إدارة وعرض التقارير الطبية للحيوانات المسجلة بالعيادة',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 13,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
        // Search & Add Bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (val) {
                    context.read<DoctorReportsCubit>().searchReports(val);
                  },
                  decoration: InputDecoration(
                    hintText: 'البحث باسم الحيوان أو نوع التشخيص الطبي...',
                    hintStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey),
                    prefixIcon: const Icon(Icons.search_rounded, color: Colors.grey),
                    suffixIcon: _searchCtrl.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 16),
                            onPressed: () {
                              _searchCtrl.clear();
                              context.read<DoctorReportsCubit>().searchReports('');
                            },
                          )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    filled: true,
                    fillColor: const Color(0xFFF1F5F9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (diagCtx) => DoctorReportFormDialog(
                      onSave: (newReport) {
                        context.read<DoctorReportsCubit>().addReport(newReport);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('تم تسجيل التقرير الطبي بنجاح!', style: TextStyle(fontFamily: 'Cairo')),
                            backgroundColor: Color(0xFF0D9488),
                          ),
                        );
                      },
                    ),
                  );
                },
                icon: const Icon(Icons.add, size: 16),
                label: const Text(
                  'إضافة تقرير طبي',
                  style: TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D9488),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
        const Divider(color: Color(0xFFE2E8F0), height: 1),

        // Reports Grid list
        Expanded(
          child: Container(
            color: const Color(0xFFF8FAFC),
            padding: const EdgeInsets.all(24),
            child: BlocBuilder<DoctorReportsCubit, DoctorReportsState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator(color: Color(0xFF0D9488)));
                }

                final reports = state.filteredReports;
                if (reports.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.assignment_outlined, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        const Text(
                          'لا توجد تقارير طبية مطابقة لخيارات البحث.',
                          style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }

                // Grid based on screen width
                final screenWidth = MediaQuery.of(context).size.width;
                final crossAxisCount = screenWidth > 1100
                    ? 3
                    : screenWidth > 750
                        ? 2
                        : 1;

                return GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.5,
                  ),
                  itemCount: reports.length,
                  itemBuilder: (context, index) {
                    final report = reports[index];
                    return DoctorReportCard(
                      report: report,
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (diagCtx) => DoctorReportDetailsDialog(report: report),
                        );
                      },
                      onEdit: () {
                        showDialog(
                          context: context,
                          builder: (diagCtx) => DoctorReportFormDialog(
                            report: report,
                            onSave: (updated) {
                              context.read<DoctorReportsCubit>().updateReport(updated);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('تم تعديل وحفظ التقرير بنجاح!', style: TextStyle(fontFamily: 'Cairo')),
                                  backgroundColor: Color(0xFF0D9488),
                                ),
                              );
                            },
                          ),
                        );
                      },
                      onDelete: () {
                        _showDeleteConfirm(context, report.id, report.patientName);
                      },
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

  void _showDeleteConfirm(BuildContext context, String id, String patientName) {
    showDialog(
      context: context,
      builder: (diagCtx) => AlertDialog(
        title: const Text('حذف التقرير الطبي', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14)),
        content: Text('هل أنت متأكد من حذف السجل الطبي للحيوان "$patientName"؟ لا يمكن التراجع عن هذا الإجراء.', style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(diagCtx).pop(),
            child: const Text('إلغاء', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              context.read<DoctorReportsCubit>().deleteReport(id);
              Navigator.of(diagCtx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم حذف التقرير الطبي بنجاح!', style: TextStyle(fontFamily: 'Cairo')),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('حذف نهائي', style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
