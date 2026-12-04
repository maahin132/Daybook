
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_theme.dart';
import '../features/dashboard/screens/dashboard_screen.dart';

class DaybookApp extends StatelessWidget {
  const DaybookApp({super.key});

  static const Color midnightBlue = Color(0xFF303B59);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DAYBOOK',
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      builder: (context, child) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: midnightBlue,
            statusBarIconBrightness: Brightness.light,
            systemNavigationBarColor: midnightBlue,
            systemNavigationBarIconBrightness: Brightness.light,
            systemNavigationBarDividerColor: midnightBlue,
            systemNavigationBarContrastEnforced: false,
          ),
          child: child!,
        );
      },
      home: const DashboardScreen(),
    );
  }
}
