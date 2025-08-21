import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'router.dart';

class RendomApp extends StatelessWidget {
  const RendomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rendom',
      theme: AppTheme.dark,          // our custom dark theme
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.auth,  // start on Auth for now
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
