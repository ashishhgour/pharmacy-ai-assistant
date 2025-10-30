import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/config/app_config.dart';
import 'core/utils/logger.dart';
import 'data/services/ai/openai_service.dart';
import 'di/injection_container.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize app configuration
    await AppConfig.instance.initialize();
    print('✅ App config initialized');

    // Initialize logger
    Logger.instance.initialize();
    print('✅ Logger initialized');

    // Initialize dependency injection
    await configureDependencies();
    print('✅ Dependencies configured');

    // Initialize manual services
    registerManualServices();
    print('✅ Manual services registered');

    // Initialize OpenAI mock mode if enabled in config
    final openaiService = getIt.get<OpenAIService>();
    if (AppConfig.instance.useMockMode) {
      openaiService.setMockMode(true);
      print('🧪 OpenAI Mock Mode ENABLED - using mock responses');
    } else {
      print('🌐 OpenAI Mock Mode DISABLED - using real API');
    }
  } catch (e, stackTrace) {
    print('❌ Error during initialization: $e');
    print('Stack trace: $stackTrace');
    // Continue anyway
  }

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // Run app (Sentry disabled for now to avoid build issues)
  runApp(const PharmacyAssistantApp());
}
