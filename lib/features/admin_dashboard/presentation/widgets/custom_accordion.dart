import 'package:flutter/material.dart';

class CustomAccordion extends StatefulWidget {
  final String title;
  final Widget child;

  const CustomAccordion({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  State<CustomAccordion> createState() => _CustomAccordionState();
}

class _CustomAccordionState extends State<CustomAccordion> {
  bool isOpen = false;

  void toggle() => setState(() => isOpen = !isOpen);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Column(
        children: [
          ListTile(
            title: Text(widget.title),
            trailing: Icon(isOpen
                ? Icons.keyboard_arrow_up
                : Icons.keyboard_arrow_down),
            onTap: toggle,
          ),

          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            child: isOpen
                ? Padding(
              padding: const EdgeInsets.all(12),
              child: widget.child,
            )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}