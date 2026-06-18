import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

// Core
import 'core/routing/router.dart';
import 'core/services/service_locator.dart';
import 'core/theme/theme.dart';

// Cubits
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/admin_dashboard/presentation/manager/cubit/admin_dashboard_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize get_it dependencies
  await setupLocator();

  runApp(const SahalatApp());
}

class SahalatApp extends StatelessWidget {
  const SahalatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) => sl<AuthCubit>()..checkAuthStatus(),
        ),
        BlocProvider<AdminModulesCubit>(
          create: (context) => AdminModulesCubit()..loadAccount("admin"),
        ),
      ],
      child: MaterialApp.router(
        title: 'سهالات (Sahalat)',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        
        // Forces RTL and Arabic locale configurations
        locale: const Locale('ar'),
        supportedLocales: const [
          Locale('ar'),
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],

        routerConfig: AppRouter.router,
      ),
    );
  }
}
