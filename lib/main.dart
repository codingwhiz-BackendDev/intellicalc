import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'core/constants/app_constants.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize storage
  await StorageService.instance.initialize();
  
  runApp(
    const ProviderScope(
      child: IntelliCalcApp(),
    ),
  );
}

class IntelliCalcApp extends ConsumerWidget {
  const IntelliCalcApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = StorageService.instance.getSettings();
    
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppThemeConfig.getTheme(
        settings.theme,
        settings.darkMode,
        settings.amoledMode,
      ),
      routerConfig: AppRouter.router,
    );
  }
}
