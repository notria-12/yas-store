import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/di/service_locator.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/cart/viewmodels/cart_view_model.dart';

void main() {
  setupServiceLocator();
  runApp(const YasStoreApp());
}

class YasStoreApp extends StatelessWidget {
  const YasStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<CartViewModel>(
          create: (_) => sl<CartViewModel>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'YAS Store',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
