import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/veterinary_clinic/domain/entities/vet_patient.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/cubit/vet_patients_cubit.dart';
import 'package:sahalat/features/veterinary_clinic/presentation/cubit/vet_patients_state.dart';
import 'vet_patient_form_dialog.dart';

class VetPatientsView extends StatefulWidget {
  const VetPatientsView({super.key});

  @override
  State<VetPatientsView> createState() => _VetPatientsViewState();
}

class _VetPatientsViewState extends State<VetPatientsView> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VetPatientsCubit, VetPatientsState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: AppLoader());
        }

        final selected = state.selectedPatient;

        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Action Header Row
              _buildHeader(context),
              AppSpacing.v24,
              // Search Bar Row
              _buildSearchBar(context, state.searchQuery),
              AppSpacing.v24,
              // Split Content Layout
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Left Side: Selected Patient Details
                    Expanded(
                      flex: 2,
                      child: selected == null
                          ? _buildEmptyState()
                          : _buildPatientDetailsCard(context, selected),
                    ),
                    AppSpacing.h24,
                    // Right Side: List of Patients
                    Container(
                      width: 300,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: _buildPatientsList(context, state.filteredPatients, selected),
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

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'سجلات المرضى',
              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 24),
            ),
            AppSpacing.v4,
            Text(
              'إدارة الحيوانات والسجلات الطبية للعيادة',
              style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey[600]),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {
            showDialog(
              context: context,
              builder: (dialogCtx) => VetPatientFormDialog(
                onSave: (newPatient) {
                  context.read<VetPatientsCubit>().registerPatient(newPatient);
                },
              ),
            );
          },
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('تسجيل مريض جديد'),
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

  Widget _buildSearchBar(BuildContext context, String query) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextFormField(
        initialValue: query,
        onChanged: (val) {
          context.read<VetPatientsCubit>().searchPatients(val);
        },
        style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
        decoration: const InputDecoration(
          hintText: 'ابحث بالاسم، صاحب الحيوان، أو رقم الشريحة...',
          prefixIcon: Icon(Icons.search_rounded, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          'الرجاء اختيار مريض من القائمة لعرض سجلاته الطبية.',
          style: TextStyle(fontFamily: 'Cairo', fontSize: 14, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildPatientsList(BuildContext context, List<VetPatient> list, VetPatient? selected) {
    if (list.isEmpty) {
      return const Center(
        child: Text(
          'لا يوجد نتائج تطابق البحث.',
          style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: list.length,
      separatorBuilder: (context, index) => const Divider(height: 12, color: AppColors.border),
      itemBuilder: (context, index) {
        final p = list[index];
        final bool isSelected = selected?.id == p.id;

        return InkWell(
          onTap: () {
            context.read<VetPatientsCubit>().selectPatient(p.id);
          },
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFFEEF2FF) : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? const Color(0xFFC7D2FE) : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: isSelected ? const Color(0xFF6366F1) : const Color(0xFFF1F5F9),
                  foregroundColor: isSelected ? Colors.white : Colors.black87,
                  radius: 18,
                  child: const Icon(Icons.pets_rounded, size: 16),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: isSelected ? const Color(0xFF4338CA) : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${p.ownerName} • ${p.age}',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 10,
                          color: isSelected ? const Color(0xFF6366F1) : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 12,
                  color: isSelected ? const Color(0xFF6366F1) : Colors.grey,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPatientDetailsCard(BuildContext context, VetPatient p) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Tab bar
          Container(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF6366F1),
              unselectedLabelColor: Colors.grey[600],
              indicatorColor: const Color(0xFF6366F1),
              labelStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
              tabs: const [
                Tab(text: 'المعلومات'),
                Tab(text: 'السجل الطبي'),
                Tab(text: 'التطعيمات'),
              ],
            ),
          ),
          // Tab views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildInfoTab(context, p),
                _buildMedicalHistoryTab(p),
                _buildVaccinationsTab(p),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTab(BuildContext context, VetPatient p) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card: Name, Breed, age, edit button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFFEEF2FF),
                    foregroundColor: const Color(0xFF6366F1),
                    child: const Icon(Icons.pets, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name,
                        style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      Text(
                        'النوع: ${p.type} • السلالة: ${p.breed}',
                        style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ],
              ),
              OutlinedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (dialogCtx) => VetPatientFormDialog(
                      initialPatient: p,
                      onSave: (updatedPatient) {
                        context.read<VetPatientsCubit>().updatePatient(updatedPatient);
                      },
                    ),
                  );
                },
                icon: const Icon(Icons.edit_outlined, size: 14),
                label: const Text('تعديل'),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  foregroundColor: Colors.black87,
                  textStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 16),

          // Two Column info grid: Owner Info & Medical Info
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Owner Info (Left)
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'معلومات المالك',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF4F46E5)),
                      ),
                      const SizedBox(height: 12),
                      _buildInfoRow(Icons.person_outline, 'الاسم', p.ownerName),
                      _buildInfoRow(Icons.phone_iphone_outlined, 'الجوال', p.ownerPhone),
                      _buildInfoRow(Icons.email_outlined, 'البريد', p.ownerEmail),
                      _buildInfoRow(Icons.location_on_outlined, 'العنوان', p.ownerAddress),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Medical Specs (Right)
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'المعلومات الطبية',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF4F46E5)),
                      ),
                      const SizedBox(height: 12),
                      _buildInfoRow(Icons.monitor_weight_outlined, 'الوزن', '${p.weight} كجم'),
                      _buildInfoRow(Icons.color_lens_outlined, 'اللون', p.color),
                      _buildInfoRow(Icons.qr_code_scanner_outlined, 'رقم الشريحة', p.microchipNo),
                      _buildInfoRow(Icons.calendar_today_outlined, 'تاريخ التسجيل', p.registrationDate),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Health Indicators Badges
          _buildHealthAlertBox(
            title: 'حساسية',
            content: p.allergies,
            color: const Color(0xFFDC2626),
            bgColor: const Color(0xFFFEF2F2),
            borderColor: const Color(0xFFFCA5A5),
          ),
          const SizedBox(height: 12),
          _buildHealthAlertBox(
            title: 'حالات مزمنة',
            content: p.chronicConditions,
            color: const Color(0xFFD97706),
            bgColor: const Color(0xFFFFFBEB),
            borderColor: const Color(0xFFFDE68A),
          ),
          const SizedBox(height: 12),
          _buildHealthAlertBox(
            title: 'أدوية حالية',
            content: p.currentMedications,
            color: const Color(0xFF2563EB),
            bgColor: const Color(0xFFEFF6FF),
            borderColor: const Color(0xFFBFDBFE),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey[600]),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthAlertBox({
    required String title,
    required String content,
    required Color color,
    required Color bgColor,
    required Color borderColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: color, size: 16),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 12, color: color),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            content,
            style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicalHistoryTab(VetPatient p) {
    // We will render the specific joint inflammation case if the patient is شموخ
    // For other patients, we can show a similar formatted medical visit card or empty state
    final isShamookh = p.id == 'PT-001';

    if (!isShamookh) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.assignment_turned_in_outlined, size: 48, color: Colors.grey),
              SizedBox(height: 12),
              Text(
                'لا يوجد سجلات طبية سابقة لهذا المريض.',
                style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Title & Price Tag
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'التهاب مفاصل خفيف',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'ريال 850.00',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 2),
            // Date
            const Text(
              '٢ يونيو ٢٠٢٦',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),

            // Cause Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'السبب: ',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Colors.black87,
                  ),
                ),
                Expanded(
                  child: Text(
                    'ضعف في المفاصل الخلفية',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Symptoms Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 4.0),
                  child: Text(
                    'الأعراض: ',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      _SymptomChip(label: 'ألم عند الضغط على المفاصل'),
                      _SymptomChip(label: 'عرج خفيف'),
                      _SymptomChip(label: 'صعوبة في الحركة'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Treatment Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'العلاج: ',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Colors.black87,
                  ),
                ),
                Expanded(
                  child: Text(
                    'مضادات التهاب • مكملات غذائية خاصة بالإبل',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 12,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Prescription Container
            const Text(
              'الوصفة الطبية:',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Item 1
                  const Text(
                    'مضاد التهاب للإبل',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '20 مل - مرة يومياً - لمدة 7 أيام',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Divider(height: 1, color: AppColors.border),
                  const SizedBox(height: 8),

                  // Item 2
                  const Text(
                    '(Glucosamine) مكملات المفاصل',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '30 جرام - مرتين يومياً - لمدة مستمر',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Divider(height: 1, color: AppColors.border),
                  const SizedBox(height: 8),

                  // Doctor Signature
                  Row(
                    children: [
                      Icon(Icons.person_pin_rounded, size: 16, color: Colors.grey[500]),
                      const SizedBox(width: 6),
                      Text(
                        'د. خالد الغامدي',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 11,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVaccinationsTab(VetPatient p) {
    // Render the specific vaccine records matching Figure 2
    final List<Map<String, dynamic>> vaccines = [
      {
        'name': 'تطعيم الجدري',
        'dateGiven': '٢٠٢٦/٠٥/٢٦',
        'nextDate': '٢٠٢٧/٠٥/٢٦',
        'remaining': '٣٥٣ يوم',
        'batchNo': 'CAM-VAC-2024-089',
        'status': 'ساري',
      },
      {
        'name': 'تطعيم الحمى القلاعية',
        'dateGiven': '٢٠٢٦/٠٥/٢٦',
        'nextDate': '٢٠٢٧/٠٥/٢٦',
        'remaining': '٣٥٣ يوم',
        'batchNo': 'CAM-FMD-2024-045',
        'status': 'ساري',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: vaccines.length,
      itemBuilder: (context, index) {
        final vac = vaccines[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row 1: Vaccine Name & Badge
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    vac['name'] as String,
                    style: const TextStyle(
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.black87,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      vac['status'] as String,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: Color(0xFF10B981),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Detail 1: Date Given
              Row(
                children: [
                  const Icon(Icons.calendar_today_rounded, size: 14, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(
                    'تاريخ التطعيم: ${vac['dateGiven']}',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 11,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Detail 2: Next Date
              Row(
                children: [
                  const Icon(Icons.access_time_rounded, size: 14, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(
                    'الموعد القادم: ${vac['nextDate']} (بعد ${vac['remaining']})',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 11,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Detail 3: Batch Number
              Row(
                children: [
                  const Icon(Icons.receipt_long_rounded, size: 14, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(
                    'رقم الدفعة: ${vac['batchNo']}',
                    style: TextStyle(
                      fontFamily: 'Cairo',
                      fontSize: 11,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SymptomChip extends StatelessWidget {
  final String label;

  const _SymptomChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 10,
          color: Colors.black87,
        ),
      ),
    );
  }
}
