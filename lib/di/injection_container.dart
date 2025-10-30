import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:logger/logger.dart';

import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../core/network/interceptors/auth_interceptor.dart';
import '../core/network/interceptors/logging_interceptor.dart';
import '../core/network/interceptors/error_interceptor.dart';
import '../core/network/network_info.dart';
import '../core/utils/logger.dart' as app_logger;
import '../data/services/database/supabase_service.dart';
import '../data/services/ai/openai_service.dart';
import '../data/services/chat_service.dart';

// Import all the generated files
// import 'injection_container.config.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  // Initialize external dependencies
  await _initializeExternalDependencies();

  // Initialize Hive
  await Hive.initFlutter();

  // Initialize Supabase
  await _initializeSupabase();

  // Register dependencies
  // getIt.init(); // Commented out until code generation is complete
}

Future<void> _initializeExternalDependencies() async {
  // Register SharedPreferences
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // Register Connectivity
  getIt.registerSingleton<Connectivity>(Connectivity());

  // Register Logger
  getIt.registerSingleton<Logger>(Logger());

  // Register App Logger
  getIt.registerSingleton<app_logger.Logger>(app_logger.Logger.instance);
}

Future<void> _initializeSupabase() async {
  try {
    // Initialize Supabase Service (which will initialize Supabase once)
    final supabaseService = SupabaseService();
    await supabaseService.initialize();
    getIt.registerSingleton<SupabaseService>(supabaseService);

    // Try to register Supabase client - it may already be initialized
    try {
      getIt.registerSingleton<SupabaseClient>(Supabase.instance.client);
    } catch (e) {
      // Already registered or Supabase not initialized yet
      Logger().w('Supabase client registration: $e');
    }
  } catch (e) {
    // Supabase already initialized or other error
    Logger().w('Supabase initialization: $e');

    // Try to register services anyway
    try {
      final supabaseService = SupabaseService();
      getIt.registerSingleton<SupabaseService>(supabaseService);

      getIt.registerSingleton<SupabaseClient>(Supabase.instance.client);
    } catch (e2) {
      Logger().e('Failed to register Supabase services: $e2');
    }
  }
}

// Manual registrations for services that need special setup
void registerManualServices() {
  // Register Dio with interceptors
  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio();

    // Base options
    dio.options.baseUrl = ApiConstants.baseUrl;
    dio.options.connectTimeout = Duration(
      milliseconds: ApiConstants.connectTimeout,
    );
    dio.options.receiveTimeout = Duration(
      milliseconds: ApiConstants.receiveTimeout,
    );
    dio.options.sendTimeout = Duration(milliseconds: ApiConstants.sendTimeout);

    // Add interceptors
    dio.interceptors.addAll([
      AuthInterceptor(getIt<SharedPreferences>()),
      LoggingInterceptor(),
      ErrorInterceptor(),
    ]);

    return dio;
  });

  // Register API Client
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));

  // Register Network Info
  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfo(getIt<Connectivity>()),
  );

  // Register OpenAI Service
  getIt.registerSingleton<OpenAIService>(OpenAIService());

  // Register Chat Service
  getIt.registerSingleton<ChatService>(
    ChatService(getIt<SupabaseService>(), getIt<OpenAIService>()),
  );
}

// Helper function to get a service
T getService<T extends Object>() => getIt.get<T>();

// Helper function to check if a service is registered
bool isServiceRegistered<T extends Object>() => getIt.isRegistered<T>();

// Helper function to reset all dependencies (useful for testing)
Future<void> resetDependencies() async {
  await getIt.reset();
  await configureDependencies();
}
