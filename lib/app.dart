import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/themes/app_theme.dart';
import 'routes/app_router.dart';

class ShopMasterApp extends StatelessWidget {
  const ShopMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ShopMaster',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router,
    );
  }
}