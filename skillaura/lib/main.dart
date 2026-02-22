import 'package:flutter/material.dart';
import 'package:skillaura/core/constants/app_router.dart';
import 'package:skillaura/core/theme/app_theme.dart';

void main() {
  runApp(const InternMatchApp());
}

class InternMatchApp extends StatelessWidget {
  const InternMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'InternMatch AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      routerConfig: appRouter,
    );
  }
}

