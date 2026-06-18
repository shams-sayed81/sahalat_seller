import 'package:flutter/material.dart';
import '../../data/models/module_model.dart';

class ModuleCard extends StatelessWidget {
  final ModuleModel module;
  final VoidCallback onToggleModule;
  final VoidCallback onTap;

  const ModuleCard({
    super.key,
    required this.module,
    required this.onToggleModule,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = module.isEnabled;
    final Color moduleColor = isEnabled ? module.color : const Color(0xFF94A3B8);
    final Color bgColor = isEnabled
        ? module.color.withValues(alpha: 0.08)
        : const Color(0xFFF1F5F9);
    final enabledCount = module.subModules.where((s) => s.isEnabled).length;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isEnabled
                ? module.color.withValues(alpha: 0.2)
                : const Color(0xFFE2E8F0),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: isEnabled
                  ? module.color.withValues(alpha: 0.08)
                  : Colors.black.withValues(alpha: 0.03),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row: icon + switch
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Icon container
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(module.icon, color: moduleColor, size: 28),
                  ),
                  const Spacer(),
                  // Switch — tap absorbed so it doesn't trigger onTap
                  GestureDetector(
                    onTap: onToggleModule,
                    child: Switch(
                      value: isEnabled,
                      activeThumbColor: Colors.white,
                      activeTrackColor: module.color,
                      inactiveThumbColor: Colors.white,
                      inactiveTrackColor: const Color(0xFFCBD5E1),
                      onChanged: (_) => onToggleModule(),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Title
              Text(
                module.title,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: isEnabled
                      ? const Color(0xFF0F172A)
                      : const Color(0xFF94A3B8),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 4),

              // Subtitle
              Text(
                module.subtitle,
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 11,
                  color: isEnabled
                      ? const Color(0xFF64748B)
                      : const Color(0xFFCBD5E1),
                  height: 1.5,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const Spacer(),

              // Bottom: feature count badge
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: isEnabled ? bgColor : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.tune_rounded,
                      size: 12,
                      color: isEnabled ? moduleColor : const Color(0xFFCBD5E1),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '$enabledCount / ${module.subModules.length} ميزة مفعّلة',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: isEnabled ? moduleColor : const Color(0xFFCBD5E1),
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
}