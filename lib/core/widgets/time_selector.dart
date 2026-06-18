import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';

class TimeSelector extends StatelessWidget {
  final String value;
  final ValueChanged<String> onPicked;
  final bool isManager;

  const TimeSelector({
    super.key,
    required this.value,
    required this.onPicked,
    this.isManager = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isManager
          ? () async {
              final initialTime = _parseTimeString(value);
              final picked = await showTimePicker(
                context: context,
                initialTime: initialTime,
              );
              if (picked != null) {
                onPicked(_formatTimeOfDay(picked));
              }
            }
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(value, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
            const Icon(Icons.access_time_rounded, size: 14, color: Colors.black45),
          ],
        ),
      ),
    );
  }

  TimeOfDay _parseTimeString(String timeStr) {
    try {
      final parts = timeStr.split(' ');
      final hm = parts[0].split(':');
      int hour = int.parse(hm[0]);
      final minute = int.parse(hm[1]);
      final period = parts[1].toUpperCase();

      if (period == 'PM' && hour != 12) hour += 12;
      if (period == 'AM' && hour == 12) hour = 0;

      return TimeOfDay(hour: hour, minute: minute);
    } catch (_) {
      return const TimeOfDay(hour: 8, minute: 0);
    }
  }

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    final minuteStr = time.minute.toString().padLeft(2, '0');
    return '${hour.toString().padLeft(2, '0')}:$minuteStr $period';
  }
}
