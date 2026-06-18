import 'package:flutter/material.dart';
import '../../data/models/sub_module_model.dart';

class SubModuleTile extends StatelessWidget {
  final String moduleId;
  final SubModuleModel subModule;
  final bool parentEnabled;
  final Color moduleColor;
  final Function(String moduleId, String subId) onToggle;

  const SubModuleTile({
    super.key,
    required this.moduleId,
    required this.subModule,
    required this.parentEnabled,
    required this.moduleColor,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEffectivelyEnabled = subModule.isEnabled && parentEnabled;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: parentEnabled ? 1.0 : 0.45,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isEffectivelyEnabled
                ? moduleColor.withValues(alpha: 0.15)
                : const Color(0xFFE2E8F0),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              // Icon container
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: isEffectivelyEnabled
                      ? moduleColor.withValues(alpha: 0.1)
                      : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  subModule.icon,
                  size: 20,
                  color: isEffectivelyEnabled
                      ? moduleColor
                      : const Color(0xFFCBD5E1),
                ),
              ),
              const SizedBox(width: 14),

              // Title + description
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subModule.title,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: isEffectivelyEnabled
                            ? const Color(0xFF0F172A)
                            : const Color(0xFF94A3B8),
                      ),
                    ),
                    if (subModule.description.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        subModule.description,
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 11,
                          color: isEffectivelyEnabled
                              ? const Color(0xFF64748B)
                              : const Color(0xFFCBD5E1),
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Toggle switch
              Switch(
                value: isEffectivelyEnabled,
                activeThumbColor: Colors.white,
                activeTrackColor: moduleColor,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: const Color(0xFFCBD5E1),
                onChanged: parentEnabled
                    ? (_) => onToggle(moduleId, subModule.id)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}