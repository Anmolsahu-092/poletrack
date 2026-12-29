import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'features/login/login_screen.dart';

void main() {
  // Phones use the built-in SQLite; the browser preview needs this one.
  if (kIsWeb) databaseFactory = databaseFactoryFfiWeb;
  runApp(const PoleTrackApp());
}

class PoleTrackApp extends StatelessWidget {
  const PoleTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFF080E1A);
    const card = Color(0xFF131A2B);

    return MaterialApp(
      title: 'PoleTrack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF59E0B),
          brightness: Brightness.dark,
          surface: background,
          surfaceContainer: card,
          surfaceContainerHigh: card,
          onSurface: const Color(0xFFF1F5F9),
          onSurfaceVariant: const Color(0xFF8A99B5),
          outlineVariant: const Color(0xFF1F2940),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}
