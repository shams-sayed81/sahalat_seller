import 'package:flutter/material.dart';
import 'package:sahalat/core/constants/colors.dart';

class AppField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool enabled;
  final bool isManager;
  final bool obscureText;
  final TextInputType? keyboardType;

  const AppField({
    super.key,
    required this.label,
    required this.controller,
    this.enabled = true,
    this.isManager = true,
    this.obscureText = false,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    final finalEnabled = enabled && isManager;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          enabled: finalEnabled,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 13,
            color: finalEnabled ? Colors.black87 : Colors.black45,
          ),
          decoration: InputDecoration(
            filled: !finalEnabled,
            fillColor: finalEnabled ? Colors.white : const Color(0xFFF1F5F9),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Colors.black)),
          ),
        ),
      ],
    );
  }
}
