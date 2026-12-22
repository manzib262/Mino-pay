import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/splash_screen.dart';

/// Application entry point.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(<DeviceOrientation>[
    DeviceOrientation.portraitUp,
  ]);
  runApp(const MiniPayApp());
}

/// Root widget of the Mini Pay application.
class MiniPayApp extends StatelessWidget {
  const MiniPayApp({super.key});

  /// MTN-inspired green used as the Material 3 seed/primary color.
  static const Color _green = Color(0xFF0C8A45);

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _green,
      brightness: Brightness.light,
    ).copyWith(primary: _green, onPrimary: Colors.white);

    return MaterialApp(
      title: 'Mini Pay',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: colorScheme.onSurface,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
