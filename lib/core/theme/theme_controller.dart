
import 'dart:async';

import 'package:material_ui/material_ui.dart';

class ThemeController extends ChangeNotifier
    with WidgetsBindingObserver {
  ThemeController._() {
    WidgetsBinding.instance.addObserver(this);

    _updateTheme();

    _timer = Timer.periodic(
      const Duration(minutes: 1),
      (_) => _updateTheme(),
    );
  }

  static final ThemeController instance = ThemeController._();

  ThemeMode _themeMode = ThemeMode.light;

  late final Timer _timer;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  ThemeMode _getCurrentTheme() {
    final hour = DateTime.now().hour;

    // Light: 6 AM to 5:59 PM
    // Dark: 6 PM to 5:59 AM
    if (hour >= 6 && hour < 18) {
      return ThemeMode.light;
    }

    return ThemeMode.dark;
  }

  void _updateTheme() {
    final newTheme = _getCurrentTheme();

    if (_themeMode == newTheme) return;

    _themeMode = newTheme;
    notifyListeners();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _updateTheme();
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
