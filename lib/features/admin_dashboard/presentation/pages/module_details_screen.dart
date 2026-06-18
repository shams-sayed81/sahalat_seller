import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager/cubit/admin_dashboard_cubit.dart';
import '../manager/cubit/admin_dashboard_state.dart';
import '../widgets/sub_module_tile.dart';

class ModuleDetailsScreen extends StatelessWidget {
  final String moduleId;

  const ModuleDetailsScreen({super.key, required this.moduleId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdminModulesCubit, AdminModulesState>(
      builder: (context, state) {
        if (state is! AdminModulesLoaded) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        final module = state.modules.firstWhere(
          (m) => m.id == moduleId,
          orElse: () => throw StateError('Module $moduleId not found'),
        );

        final bool isEnabled = module.isEnabled;
        final Color moduleColor = isEnabled ? module.color : const Color(0xFF94A3B8);
        final int enabledCount = module.subModules.where((s) => s.isEnabled).length;

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: const Color(0xFFF8FAFC),
            body: CustomScrollView(
              slivers: [
                // ── Hero App Bar ───────────────────────────────────────
                SliverAppBar(
                  expandedHeight: 200,
                  pinned: true,
                  backgroundColor: Colors.white,
                  surfaceTintColor: Colors.transparent,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                    color: const Color(0xFF0F172A),
                    onPressed: () => Navigator.pop(context),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                          colors: isEnabled
                              ? [
                                  module.color.withValues(alpha: 0.12),
                                  module.color.withValues(alpha: 0.04),
                                ]
                              : [
                                  const Color(0xFFF1F5F9),
                                  Colors.white,
                                ],
                        ),
                      ),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 48),
                              Row(
                                children: [
                                  // Icon
                                  Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: isEnabled
                                          ? module.color.withValues(alpha: 0.15)
                                          : const Color(0xFFE2E8F0),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Icon(
                                      module.icon,
                                      color: moduleColor,
                                      size: 32,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          module.title,
                                          style: const TextStyle(
                                            fontFamily: 'Cairo',
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20,
                                            color: Color(0xFF0F172A),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          module.subtitle,
                                          style: const TextStyle(
                                            fontFamily: 'Cairo',
                                            fontSize: 13,
                                            color: Color(0xFF64748B),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Master Toggle Card ─────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isEnabled
                              ? module.color.withValues(alpha: 0.2)
                              : const Color(0xFFE2E8F0),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 12,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isEnabled ? 'الوحدة مفعّلة' : 'الوحدة معطّلة',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: isEnabled ? moduleColor : const Color(0xFF94A3B8),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '$enabledCount من ${module.subModules.length} ميزات مفعّلة',
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 12,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Switch(
                            value: isEnabled,
                            activeThumbColor: Colors.white,
                            activeTrackColor: module.color,
                            inactiveThumbColor: Colors.white,
                            inactiveTrackColor: const Color(0xFFCBD5E1),
                            onChanged: (_) {
                              context.read<AdminModulesCubit>().toggleModule(moduleId);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // ── Section Header ─────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                    child: Text(
                      'الميزات والوحدات الفرعية',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Colors.grey.shade500,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),

                // ── Sub Module Tiles ───────────────────────────────────
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final sub = module.subModules[index];
                      return SubModuleTile(
                        moduleId: moduleId,
                        subModule: sub,
                        parentEnabled: isEnabled,
                        moduleColor: module.color,
                        onToggle: (mId, sId) {
                          context.read<AdminModulesCubit>().toggleSubModule(mId, sId);
                        },
                      );
                    },
                    childCount: module.subModules.length,
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 32)),
              ],
            ),
          ),
        );
      },
    );
  }
}
