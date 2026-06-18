import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sahalat/core/constants/colors.dart';
import 'package:sahalat/core/utils/custom_widgets.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:sahalat/features/auth/presentation/cubit/auth_state.dart';
import 'package:sahalat/features/auth/presentation/widgets/signup_wizard.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoginTab = true;

  // Login Form Controllers
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _fillMockCredentials(String email, String password) {
    setState(() {
      _isLoginTab = true;
      _emailController.text = email;
      _passwordController.text = password;
    });
  }

  void _handleLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().login(
            _emailController.text.trim(),
            _passwordController.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            context.go('/home');
          }
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(),
                  AppSpacing.v24,
                  _buildSegmentedTab(),
                  AppSpacing.v24,
                  Expanded(
                    child: state is AuthLoading
                        ? const Center(child: AppLoader())
                        : _isLoginTab
                            ? _buildLoginForm()
                            : const SignupWizard(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        AppSpacing.v16,
        // Sahalat Logo with shop icon
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.storefront_rounded,
            color: Colors.white,
            size: 30,
          ),
        ),
        AppSpacing.v4,
        const Text(
          'Sahalat',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        AppSpacing.v24,
        Text(
          'منصة سهالات',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
          textAlign: TextAlign.center,
        ),
        AppSpacing.v4,
        Text(
          'نظام إدارة المتاجر المتكامل',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                fontFamily: 'Cairo',
              ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSegmentedTab() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9), // Light grayish blue background
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isLoginTab = true;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _isLoginTab ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: _isLoginTab
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ]
                      : null,
                ),
                child: Text(
                  'تسجيل الدخول',
                  style: TextStyle(
                    color: _isLoginTab ? AppColors.textPrimary : AppColors.textSecondary,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                    fontSize: 16, // Bumped from 14
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isLoginTab = false;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: !_isLoginTab ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: !_isLoginTab
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ]
                      : null,
                ),
                child: Text(
                  'إنشاء حساب',
                  style: TextStyle(
                    color: !_isLoginTab ? AppColors.textPrimary : AppColors.textSecondary,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                    fontSize: 16, // Bumped from 14
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginForm() {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(
              controller: _emailController,
              labelText: 'البريد الإلكتروني',
              hintText: 'user@example.com',
              keyboardType: TextInputType.emailAddress,
              validator: AppValidators.validateEmail,
            ),
            AppSpacing.v16,
            CustomTextField(
              controller: _passwordController,
              labelText: 'كلمة المرور',
              hintText: '••••••',
              obscureText: _obscurePassword,
              validator: AppValidators.validatePassword,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: AppColors.textSecondary,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
            ),
            AppSpacing.v8,
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 30),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'نسيت كلمة المرور؟',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 14, // Bumped from 12
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            ),
            AppSpacing.v24,
            CustomButton(
              text: 'تسجيل الدخول',
              onPressed: _handleLogin,
            ),
            AppSpacing.v32,
            _buildMockShortcutsPanel(),
          ],
        ),
      ),
    );
  }

  Widget _buildMockShortcutsPanel() {
    final List<Map<String, dynamic>> activities = [
      {
        'title': 'شركة أعلاف',
        'email': 'feed@sahalat.com',
        'icon': Icons.assignment_rounded,
      },
      {
        'title': 'صيدلية',
        'email': 'seller@sahalat.com',
        'icon': Icons.storefront_rounded,
      },
      {
        'title': 'عيادة بيطرية',
        'email': 'clinic@sahalat.com',
        'icon': Icons.local_hospital_outlined,
      },
      {
        'title': 'عيادة متنقلة',
        'email': 'mobile_clinic@sahalat.com',
        'icon': Icons.local_shipping_outlined,
      },
      {
        'title': 'شركة معدات',
        'email': 'equipment@sahalat.com',
        'icon': Icons.build_outlined,
      },
      {
        'title': 'أدوات زراعية',
        'email': 'agri@sahalat.com',
        'icon': Icons.menu_book_outlined,
      },
      {
        'title': 'طبيب بيطري',
        'email': 'doctor@sahalat.com',
        'icon': Icons.account_circle_outlined,
      },
      {
        'title': 'نوع آخر',
        'email': 'other@sahalat.com',
        'icon': Icons.store_outlined,
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'اضغط على أي زر لتجربة لوحة التحكم حسب نوع النشاط',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
              fontFamily: 'Cairo',
            ),
            textAlign: TextAlign.center,
          ),
          AppSpacing.v16,
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activities.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 3.2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              final activity = activities[index];
              return _buildGridShortcutButton(
                activity['title'] as String,
                activity['email'] as String,
                activity['icon'] as IconData,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGridShortcutButton(String label, String email, IconData icon) {
    return OutlinedButton(
      onPressed: () => _fillMockCredentials(email, '123456'),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        backgroundColor: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.textSecondary, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontFamily: 'Cairo',
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
