import 'package:flutter/material.dart';

class SaveButton extends StatelessWidget {
  final bool isSaving;
  final bool isManager;
  final VoidCallback onPressed;
  final String label;
  final double? width;
  final EdgeInsetsGeometry padding;

  const SaveButton({
    super.key,
    required this.isSaving,
    required this.onPressed,
    this.isManager = true,
    this.label = 'Ø­ÙØ¸ Ø§Ù„ØªØºÙŠÙŠØ±Ø§Øª',
    this.width = 140,
    this.padding = const EdgeInsets.symmetric(vertical: 12),
  });

  @override
  Widget build(BuildContext context) {
    if (!isManager) return const SizedBox.shrink();

    final button = ElevatedButton(
      onPressed: isSaving ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        padding: padding,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: isSaving
          ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
          : Text(
              label,
              style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
            ),
    );

    if (width == null) return button;
    return SizedBox(width: width, child: button);
  }
}
