import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_tool.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_tools_cubit.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_tools_state.dart';
import 'agri_tool_card.dart';
import 'agri_tool_form_dialog.dart';
import 'agri_tool_instructions_dialog.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';

class AgriToolsView extends StatelessWidget {
  const AgriToolsView({super.key});

  void _showAddToolDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AgriToolFormDialog(
        onSave: (tool) {
          context.read<AgriToolsCubit>().addTool(tool);
        },
      ),
    );
  }

  void _showEditToolDialog(BuildContext context, AgriTool tool) {
    showDialog(
      context: context,
      builder: (ctx) => AgriToolFormDialog(
        tool: tool,
        onSave: (updated) {
          context.read<AgriToolsCubit>().updateTool(updated);
        },
      ),
    );
  }

  void _showInstructionsDialog(BuildContext context, AgriTool tool) {
    showDialog(
      context: context,
      builder: (ctx) => AgriToolInstructionsDialog(tool: tool),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final userRole = authState is Authenticated ? authState.user.role : 'user';
    final isManager = userRole == 'admin' || userRole == 'seller';

    return BlocBuilder<AgriToolsCubit, AgriToolsState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: AppLoader());
        }

        final double width = MediaQuery.of(context).size.width;
        final int crossAxisCount = width > 1200
            ? 3
            : width > 750
                ? 2
                : 1;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Title and Add Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'المعدات والأدوات الزراعية',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'عرض وتعديل مخزون المعدات المتاحة للبيع والتأجير',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  if (isManager)
                    ElevatedButton.icon(
                      onPressed: () => _showAddToolDialog(context),
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('إضافة أداة جديدة'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ),
                ],
              ),
              AppSpacing.v24,

              // Search and Filters Bar
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    // Search Input
                    TextFormField(
                      initialValue: state.searchQuery,
                      onChanged: (v) => context.read<AgriToolsCubit>().setSearchQuery(v),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search_rounded),
                        hintText: 'ابحث عن اسم الأداة، العلامة التجارية، أو بلد المنشأ...',
                        hintStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Filter dropdowns
                    Row(
                      children: [
                        // Category Filter
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: state.activeCategory,
                            items: ['الكل', 'أدوات الحراثة', 'أدوات الري', 'أدوات الحصاد', 'معدات القص والتقليم'].map((c) {
                              return DropdownMenuItem(
                                value: c,
                                child: Text(c, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) context.read<AgriToolsCubit>().setCategoryFilter(val);
                            },
                            decoration: _getFilterDecoration('التصنيف'),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Season Filter
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: state.activeSeason,
                            items: ['جميع المواسم', 'صيفي', 'شتوي', 'ربيعي', 'خريفي', 'طوال العام'].map((s) {
                              return DropdownMenuItem(
                                value: s,
                                child: Text(s, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12)),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) context.read<AgriToolsCubit>().setSeasonFilter(val);
                            },
                            decoration: _getFilterDecoration('الموسم'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              AppSpacing.v24,

              // Roster count
              Text(
                'النتائج المكتشفة: ${state.filteredTools.length} أداة',
                style: const TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Colors.black54),
              ),
              AppSpacing.v12,

              // Grid or Empty View
              if (state.filteredTools.isEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 60),
                  child: Column(
                    children: [
                      Icon(Icons.inventory_2_outlined, size: 72, color: Colors.grey[300]),
                      AppSpacing.v16,
                      const Text(
                        'لا توجد أدوات مطابقة لخيارات البحث الحالية',
                        style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black54),
                      ),
                    ],
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: state.filteredTools.length,
                  itemBuilder: (context, index) {
                    final tool = state.filteredTools[index];
                    return AgriToolCard(
                      tool: tool,
                      onEdit: () => _showEditToolDialog(context, tool),
                      onShowInstructions: () => _showInstructionsDialog(context, tool),
                    );
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  InputDecoration _getFilterDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.black54),
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.border)),
    );
  }
}
