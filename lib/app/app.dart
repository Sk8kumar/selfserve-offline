import 'package:flutter/material.dart';

import 'router/app_router.dart';
import 'theme/foundations/app_theme.dart';

class PineOneApp extends StatelessWidget {
  const PineOneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      routerConfig: AppRouter.config,
    );
  }
}
