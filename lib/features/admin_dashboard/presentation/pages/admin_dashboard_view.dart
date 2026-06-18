import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../manager/cubit/admin_dashboard_cubit.dart';
import '../manager/cubit/admin_dashboard_state.dart';
import '../widgets/module_card.dart';
import 'module_details_screen.dart';

class AdminModulesView extends StatelessWidget {
  const AdminModulesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        body: BlocBuilder<AdminModulesCubit, AdminModulesState>(
          builder: (context, state) {
            if (state is! AdminModulesLoaded) {
              return const Center(child: CircularProgressIndicator());
            }

            final modules = state.modules;
            final enabledCount = modules.where((m) => m.isEnabled).length;
            final screenWidth = MediaQuery.of(context).size.width;
            final isDesktop = screenWidth >= 900;
            final crossAxisCount = isDesktop ? 3 : (screenWidth >= 600 ? 2 : 2);

            return CustomScrollView(
              slivers: [
                // ── Premium App Bar ──────────────────────────────────────
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 140,
                  backgroundColor: Colors.white,
                  surfaceTintColor: Colors.transparent,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                          colors: [Color(0xFFEFF6FF), Colors.white],
                        ),
                      ),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF2563EB).withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(
                                      Icons.admin_panel_settings_rounded,
                                      color: Color(0xFF2563EB),
                                      size: 24,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'لوحة تحكم المدير',
                                        style: TextStyle(
                                          fontFamily: 'Cairo',
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                          color: Color(0xFF0F172A),
                                        ),
                                      ),
                                      Text(
                                        '$enabledCount من ${modules.length} وحدات مفعّلة',
                                        style: const TextStyle(
                                          fontFamily: 'Cairo',
                                          fontSize: 12,
                                          color: Color(0xFF64748B),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(1),
                    child: Container(height: 1, color: const Color(0xFFE2E8F0)),
                  ),
                ),

                // ── Stats Summary Row ────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Row(
                      children: [
                        _StatChip(
                          label: 'مفعّلة',
                          count: enabledCount,
                          color: const Color(0xFF16A34A),
                          icon: Icons.check_circle_outline_rounded,
                        ),
                        const SizedBox(width: 10),
                        _StatChip(
                          label: 'معطّلة',
                          count: modules.length - enabledCount,
                          color: const Color(0xFFDC2626),
                          icon: Icons.cancel_outlined,
                        ),
                        const SizedBox(width: 10),
                        _StatChip(
                          label: 'الإجمالي',
                          count: modules.length,
                          color: const Color(0xFF2563EB),
                          icon: Icons.grid_view_rounded,
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Section Label ────────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
                    child: Text(
                      'الوحدات والأنظمة',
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

                // ── Modules GridView ─────────────────────────────────────
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: isDesktop ? 0.85 : 0.82,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final module = modules[index];
                        return ModuleCard(
                          module: module,
                          onToggleModule: () {
                            context
                                .read<AdminModulesCubit>()
                                .toggleModule(module.id);
                          },
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: context.read<AdminModulesCubit>(),
                                  child: ModuleDetailsScreen(moduleId: module.id),
                                ),
                              ),
                            );
                          },
                        );
                      },
                      childCount: modules.length,
                    ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 32)),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ── Helper: Stat Chip ────────────────────────────────────────────────────────
class _StatChip extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  final IconData icon;

  const _StatChip({
    required this.label,
    required this.count,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.15)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 16),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: color,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 10,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}