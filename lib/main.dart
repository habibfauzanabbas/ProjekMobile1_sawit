import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/main_navigation_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: SawitSehatApp(),
    ),
  );
}

class SawitSehatApp extends StatelessWidget {
  const SawitSehatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SawitSehat',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainNavigationScreen(),
    );
  }
}
