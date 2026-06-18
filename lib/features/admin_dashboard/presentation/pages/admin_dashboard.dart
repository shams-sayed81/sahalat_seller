import 'package:flutter/material.dart';

import 'admin_dashboard_view.dart';


class AdminModulesApp extends StatelessWidget {
  const AdminModulesApp({super.key});
  static const String routeName ='/admin-dashboard';

  @override
  Widget build(BuildContext context) {
    return const AdminModulesView();
  }
}