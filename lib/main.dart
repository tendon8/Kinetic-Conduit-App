import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(const KineticConduitApp());
}

class KineticConduitApp extends StatelessWidget {
  const KineticConduitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Kinetic Conduit',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: const DashboardScreen(),
    );
  }
}
