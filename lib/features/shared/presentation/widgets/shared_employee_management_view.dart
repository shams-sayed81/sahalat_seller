import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/shared/domain/entities/shared_employee.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_employee_cubit.dart';
import 'package:sahalat/features/shared/presentation/cubit/shared_employee_state.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';

class SharedEmployeeManagementView extends StatelessWidget {
  const SharedEmployeeManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthCubit>().state;
    final userRole = authState is Authenticated ? authState.user.role : 'user';
    final isManager = userRole == 'admin' || userRole == 'seller';

    return BlocBuilder<SharedEmployeeCubit, SharedEmployeeState>(
      builder: (context, state) {
        if (state.isLoading) return const Center(child: AppLoader());

        return Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Header ──
                const Text(
                  'إدارة الموظفين',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, fontFamily: 'Cairo'),
                ),
                AppSpacing.v4,
                Text(
                  'إدارة فريق العمل والتحكم في الصلاحيات',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13, fontFamily: 'Cairo'),
                ),
                AppSpacing.v12,

                if (!isManager)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      border: Border.all(color: const Color(0xFFF59E0B)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.info_outline_rounded, color: Color(0xFFF59E0B), size: 20),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'وضع عرض فقط - لا تملك صلاحيات إدارة الموظفين',
                            style: TextStyle(fontFamily: 'Cairo', fontSize: 13, color: Color(0xFF92400E), fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),

                if (isManager) ...[
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _showAddEmployeeDialog(context, state.availableRoles),
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('+ إضافة موظف جديد'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    ),
                  ),
                  AppSpacing.v24,
                ],

                // ── Stats Grid ──
                _buildStatsGrid(state),
                AppSpacing.v24,

                // ── Roles Guide ──
                _buildRolesGuide(state.availableRoles),
                AppSpacing.v24,

                // ── Employee Cards ──
                const Text(
                  'قائمة الموظفين',
                  style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
                ),
                AppSpacing.v12,
                ...state.employees.map((emp) {
                  final role = state.availableRoles.firstWhere(
                    (r) => r.id == emp.roleId,
                    orElse: () => SharedEmployeeRole(
                      id: emp.roleId,
                      name: emp.roleId,
                      icon: Icons.badge_outlined,
                      color: Colors.grey,
                      permissions: const [],
                    ),
                  );

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _EmployeeCard(
                      employee: emp,
                      role: role,
                      availableRoles: state.availableRoles,
                      onEdit: isManager ? () => _showEditEmployeeDialog(context, emp, state.availableRoles) : null,
                      onToggle: isManager ? () => context.read<SharedEmployeeCubit>().toggleStatus(emp.id) : null,
                      onDelete: (isManager && emp.roleId != 'systemAdmin' && emp.roleId != 'admin')
                          ? () => context.read<SharedEmployeeCubit>().deleteEmployee(emp.id)
                          : null,
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  // ── Stats Grid ────────────────────────────────────────────────────────

  Widget _buildStatsGrid(SharedEmployeeState state) {
    final items = [
      _StatItem('إجمالي الموظفين', '${state.totalCount}', Icons.groups_rounded, const Color(0xFF3B82F6)),
      _StatItem('نشط', '${state.activeCount}', Icons.check_circle_outline_rounded, const Color(0xFF10B981)),
      _StatItem('معطل', '${state.disabledCount}', Icons.cancel_outlined, const Color(0xFFF59E0B)),
      _StatItem('مدير', '${state.managerCount}', Icons.admin_panel_settings_outlined, const Color(0xFF8B5CF6)),
      _StatItem('موظف', '${state.staffCount}', Icons.badge_outlined, const Color(0xFFEC4899)),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.4,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => _buildStatCard(items[i]),
    );
  }

  Widget _buildStatCard(_StatItem item) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(item.icon, color: item.color, size: 20),
          const SizedBox(height: 6),
          Text(item.value,
              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 20, color: item.color)),
          Text(item.label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.black54)),
        ],
      ),
    );
  }

  // ── Roles Guide ───────────────────────────────────────────────────────────

  Widget _buildRolesGuide(List<SharedEmployeeRole> roles) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('دليل الأدوار والصلاحيات',
              style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15)),
          AppSpacing.v12,
          ...roles.map((role) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: role.color.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(role.icon, color: role.color, size: 16),
                          ),
                          const SizedBox(width: 10),
                          Text(role.name,
                              style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: role.color)),
                        ],
                      ),
                      AppSpacing.v8,
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: role.permissions
                            .map((p) => Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: role.color.withValues(alpha: 0.06),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(p,
                                      style: TextStyle(
                                          fontFamily: 'Cairo', fontSize: 11, color: role.color)),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }

  void _showAddEmployeeDialog(BuildContext context, List<SharedEmployeeRole> roles) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: _AddEmployeeDialog(
          roles: roles,
          onSave: (name, email, phone, roleId) {
            context.read<SharedEmployeeCubit>().addEmployee(
                  name: name,
                  email: email,
                  phone: phone,
                  roleId: roleId,
                );
          },
        ),
      ),
    );
  }

  void _showEditEmployeeDialog(BuildContext context, SharedEmployee emp, List<SharedEmployeeRole> roles) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: _EditEmployeeDialog(
          employee: emp,
          roles: roles,
          onSave: (updated) => context.read<SharedEmployeeCubit>().updateEmployee(updated),
        ),
      ),
    );
  }
}

// ── Stat helper ───────────────────────────────────────────────────────────────

class _StatItem {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  const _StatItem(this.label, this.value, this.icon, this.color);
}

// ─── Employee Card ────────────────────────────────────────────────────────────

class _EmployeeCard extends StatelessWidget {
  final SharedEmployee employee;
  final SharedEmployeeRole role;
  final List<SharedEmployeeRole> availableRoles;
  final VoidCallback? onEdit;
  final VoidCallback? onToggle;
  final VoidCallback? onDelete;

  const _EmployeeCard({
    required this.employee,
    required this.role,
    required this.availableRoles,
    this.onEdit,
    this.onToggle,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final bool isOnline = employee.lastLogin != null &&
        now.difference(employee.lastLogin!).inMinutes < 15;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: role.color.withValues(alpha: 0.12),
                child: Icon(role.icon, color: role.color, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(employee.name,
                            style: const TextStyle(
                                fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(width: 6),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isOnline ? const Color(0xFF10B981) : Colors.grey[300],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: role.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(role.name,
                          style: TextStyle(
                              fontFamily: 'Cairo', fontSize: 11, color: role.color, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
              if (onToggle != null)
                Switch.adaptive(
                  value: employee.isActive,
                  activeThumbColor: const Color(0xFF10B981),
                  onChanged: (val) => onToggle!(),
                ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 10),

          // Details Grid
          _metaItem(Icons.phone_outlined, employee.phone),
          const SizedBox(height: 6),
          _metaItem(Icons.email_outlined, employee.email),
          const SizedBox(height: 6),
          _metaItem(
            Icons.access_time_rounded,
            employee.lastLogin != null
                ? 'آخر دخول: ${_formatDateTime(employee.lastLogin!)}'
                : 'لم يسجل دخول بعد',
          ),
          const SizedBox(height: 6),
          _metaItem(
            Icons.calendar_today_outlined,
            'تاريخ الإضافة: ${_formatDateTime(employee.addedDate)}',
          ),

          if (onEdit != null || onDelete != null) ...[
            const SizedBox(height: 10),
            const Divider(height: 1),
            const SizedBox(height: 10),

            // Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (onEdit != null)
                  OutlinedButton.icon(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit_outlined, size: 14),
                    label: const Text('تعديل البيانات'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black87,
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 11),
                    ),
                  ),
                if (onDelete != null) ...[
                  const SizedBox(width: 8),
                  OutlinedButton.icon(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline_rounded, size: 14),
                    label: const Text('حذف الموظف'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFEF4444),
                      side: const BorderSide(color: Color(0xFFFCA5A5)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      textStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 11),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _metaItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey[400]),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
              overflow: TextOverflow.ellipsis,
              maxLines: 1),
        ),
      ],
    );
  }

  String _formatDateTime(DateTime dt) {
    return '${dt.year}/${dt.month.toString().padLeft(2, '0')}/${dt.day.toString().padLeft(2, '0')} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}

// ─── Add Employee Dialog ──────────────────────────────────────────────────────

class _AddEmployeeDialog extends StatefulWidget {
  final List<SharedEmployeeRole> roles;
  final void Function(String name, String email, String phone, String roleId) onSave;
  const _AddEmployeeDialog({required this.roles, required this.onSave});

  @override
  State<_AddEmployeeDialog> createState() => _AddEmployeeDialogState();
}

class _AddEmployeeDialogState extends State<_AddEmployeeDialog> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  SharedEmployeeRole? _selectedRole;

  @override
  void initState() {
    super.initState();
    if (widget.roles.isNotEmpty) {
      _selectedRole = widget.roles.first;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      insetPadding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('إضافة موظف جديد',
                    style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 17)),
                IconButton(icon: const Icon(Icons.close_rounded), onPressed: () => Navigator.of(context).pop()),
              ],
            ),
            AppSpacing.v16,
            _field('اسم الموظف *', controller: _nameCtrl, hint: 'أدخل الاسم الثلاثي'),
            AppSpacing.v12,
            _field('رقم الجوال *', controller: _phoneCtrl, hint: '+9665xxxxxxxx'),
            AppSpacing.v12,
            _field('البريد الإلكتروني *', controller: _emailCtrl, hint: 'name@example.com'),
            AppSpacing.v12,
            _field('كلمة المرور المؤقتة *', controller: _passwordCtrl, hint: '••••••••', obscure: true),
            AppSpacing.v12,
            const Text('الدور الوظيفي',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
            AppSpacing.v8,
            Container(
              decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(8)),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<SharedEmployeeRole>(
                  value: _selectedRole,
                  isExpanded: true,
                  icon: const Padding(padding: EdgeInsets.only(left: 12), child: Icon(Icons.keyboard_arrow_down_rounded)),
                  onChanged: (val) { if (val != null) setState(() => _selectedRole = val); },
                  items: widget.roles.map((r) => DropdownMenuItem(
                        value: r,
                        child: Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 12),
                           child: Row(children: [
                             Icon(r.icon, size: 16, color: r.color),
                             AppSpacing.h8,
                             Text(r.name, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13)),
                           ]),
                        ),
                      )).toList(),
                ),
              ),
            ),
            AppSpacing.v12,
            if (_selectedRole != null)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('صلاحيات ${_selectedRole!.name}:',
                        style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
                    AppSpacing.v8,
                    ..._selectedRole!.permissions.map((p) => Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(children: [
                            const Icon(Icons.check_rounded, size: 14, color: Color(0xFF10B981)),
                            AppSpacing.h8,
                            Expanded(child: Text(p, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                          ]),
                        )),
                  ],
                ),
              ),
            AppSpacing.v24,
            Row(children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if (_nameCtrl.text.isEmpty || _emailCtrl.text.isEmpty || _phoneCtrl.text.isEmpty || _selectedRole == null) {
                      return;
                    }
                    widget.onSave(_nameCtrl.text.trim(), _emailCtrl.text.trim(), _phoneCtrl.text.trim(), _selectedRole!.id);
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('إضافة الموظف', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('إلغاء',
                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, color: Colors.black54)),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, {TextEditingController? controller, String? hint, bool obscure = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13, fontFamily: 'Cairo'),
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

// ─── Edit Employee Dialog ─────────────────────────────────────────────────────

class _EditEmployeeDialog extends StatefulWidget {
  final SharedEmployee employee;
  final List<SharedEmployeeRole> roles;
  final void Function(SharedEmployee updated) onSave;
  const _EditEmployeeDialog({required this.employee, required this.roles, required this.onSave});

  @override
  State<_EditEmployeeDialog> createState() => _EditEmployeeDialogState();
}

class _EditEmployeeDialogState extends State<_EditEmployeeDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _phoneCtrl;
  late SharedEmployeeRole _selectedRole;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.employee.name);
    _emailCtrl = TextEditingController(text: widget.employee.email);
    _phoneCtrl = TextEditingController(text: widget.employee.phone);
    _selectedRole = widget.roles.firstWhere(
      (r) => r.id == widget.employee.roleId,
      orElse: () => widget.roles.first,
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      insetPadding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('تعديل بيانات الموظف',
                    style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 17)),
                IconButton(icon: const Icon(Icons.close_rounded), onPressed: () => Navigator.of(context).pop()),
              ],
            ),
            AppSpacing.v16,
            _field('اسم الموظف', controller: _nameCtrl),
            AppSpacing.v12,
            _field('رقم الجوال', controller: _phoneCtrl),
            AppSpacing.v12,
            _field('البريد الإلكتروني', controller: _emailCtrl),
            AppSpacing.v12,
            _field('كلمة المرور الجديدة', hint: '••••••••'),
            AppSpacing.v12,
            const Text('الدور الوظيفي',
                style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
            AppSpacing.v8,
            Container(
              decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(8)),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<SharedEmployeeRole>(
                  value: _selectedRole,
                  isExpanded: true,
                  icon: const Padding(padding: EdgeInsets.only(left: 12), child: Icon(Icons.keyboard_arrow_down_rounded)),
                  onChanged: (val) { if (val != null) setState(() => _selectedRole = val); },
                  items: widget.roles.map((r) => DropdownMenuItem(
                        value: r,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(children: [
                            Icon(r.icon, size: 16, color: r.color),
                            AppSpacing.h8,
                            Text(r.name, style: const TextStyle(fontFamily: 'Cairo', fontSize: 13)),
                          ]),
                        ),
                      )).toList(),
                ),
              ),
            ),
            AppSpacing.v12,
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('صلاحيات ${_selectedRole.name}:',
                      style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
                  AppSpacing.v8,
                  ..._selectedRole.permissions.map((p) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(children: [
                          const Icon(Icons.check_rounded, size: 14, color: Color(0xFF10B981)),
                          AppSpacing.h8,
                          Expanded(child: Text(p, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12))),
                        ]),
                      )),
                ],
              ),
            ),
            AppSpacing.v24,
            Row(children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    widget.onSave(widget.employee.copyWith(
                      name: _nameCtrl.text.trim(),
                      email: _emailCtrl.text.trim(),
                      phone: _phoneCtrl.text.trim(),
                      roleId: _selectedRole.id,
                    ));
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('حفظ التغييرات', style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('إلغاء',
                      style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, color: Colors.black54)),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _field(String label, {TextEditingController? controller, String? hint, bool obscure = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          style: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13, fontFamily: 'Cairo'),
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
