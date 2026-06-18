import 'package:flutter/material.dart';
import 'package:sahalat/features/veterinary_doctor/domain/entities/doctor_appointment.dart';

class DoctorBookingDialog extends StatefulWidget {
  final String? initialPatientName;
  final String? initialPatientPhone;
  final ValueChanged<DoctorAppointment> onSave;

  const DoctorBookingDialog({
    super.key,
    this.initialPatientName,
    this.initialPatientPhone,
    required this.onSave,
  });

  @override
  State<DoctorBookingDialog> createState() => _DoctorBookingDialogState();
}

class _DoctorBookingDialogState extends State<DoctorBookingDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _timeCtrl;
  DateTime _selectedDate = DateTime(2026, 6, 8);
  String _caseType = 'عادية';

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.initialPatientName);
    _phoneCtrl = TextEditingController(text: widget.initialPatientPhone);
    _timeCtrl = TextEditingController(text: '11:00 ص');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _timeCtrl.dispose();
    super.dispose();
  }

  void _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2027, 12, 31),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 450,
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'حجز موعد جديد',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'اسم المريض الكامل',
                  labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12),
                  border: OutlineInputBorder(),
                ),
                style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
                validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال اسم المريض' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneCtrl,
                decoration: const InputDecoration(
                  labelText: 'رقم الجوال',
                  labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                style: const TextStyle(fontSize: 13),
                validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال رقم الجوال' : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => _selectDate(context),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'تاريخ الموعد',
                          labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12),
                          border: OutlineInputBorder(),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${_selectedDate.year}/${_selectedDate.month}/${_selectedDate.day}',
                              style: const TextStyle(fontSize: 13),
                            ),
                            const Icon(Icons.calendar_today_rounded, size: 16, color: Colors.grey),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _timeCtrl,
                      decoration: const InputDecoration(
                        labelText: 'الوقت',
                        labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12),
                        border: OutlineInputBorder(),
                      ),
                      style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
                      validator: (val) => val == null || val.isEmpty ? 'يرجى إدخال الوقت' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _caseType,
                decoration: const InputDecoration(
                  labelText: 'نوع الحالة',
                  labelStyle: TextStyle(fontFamily: 'Cairo', fontSize: 12),
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) {
                  if (val != null) setState(() => _caseType = val);
                },
                items: const [
                  DropdownMenuItem(value: 'عادية', child: Text('عادية', style: TextStyle(fontFamily: 'Cairo', fontSize: 13))),
                  DropdownMenuItem(value: 'طوارئ', child: Text('طوارئ', style: TextStyle(fontFamily: 'Cairo', fontSize: 13))),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('إلغاء', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.grey)),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final today = DateTime(2026, 6, 8);
                        final isToday = _selectedDate.year == today.year &&
                            _selectedDate.month == today.month &&
                            _selectedDate.day == today.day;
                        final status = isToday ? 'اليوم' : 'قادمة';

                        final newApp = DoctorAppointment(
                          id: 'APP-${1000 + DateTime.now().millisecond}',
                          patientName: _nameCtrl.text.trim(),
                          patientPhone: _phoneCtrl.text.trim(),
                          date: _selectedDate,
                          time: _timeCtrl.text.trim(),
                          status: status,
                          caseType: _caseType,
                        );
                        widget.onSave(newApp);
                        Navigator.of(context).pop();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F172A),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    child: const Text('حجز الموعد', style: TextStyle(fontFamily: 'Cairo', fontSize: 13, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
