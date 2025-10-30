import 'package:get_it/get_it.dart';

/// Service locator for dependency injection
/// This provides a centralized way to access services throughout the app
class ServiceLocator {
  static final GetIt _getIt = GetIt.instance;
  
  /// Get a service by type
  static T get<T extends Object>() => _getIt.get<T>();
  
  /// Get a service by type with a name
  static T getNamed<T extends Object>(String name) => _getIt.get<T>(instanceName: name);
  
  /// Check if a service is registered
  static bool isRegistered<T extends Object>() => _getIt.isRegistered<T>();
  
  /// Check if a service is registered with a name
  static bool isRegisteredNamed<T extends Object>(String name) => 
      _getIt.isRegistered<T>(instanceName: name);
  
  /// Register a singleton service
  static void registerSingleton<T extends Object>(T instance) {
    if (!_getIt.isRegistered<T>()) {
      _getIt.registerSingleton<T>(instance);
    }
  }
  
  /// Register a singleton service with a name
  static void registerSingletonNamed<T extends Object>(T instance, String name) {
    if (!_getIt.isRegistered<T>(instanceName: name)) {
      _getIt.registerSingleton<T>(instance, instanceName: name);
    }
  }
  
  /// Register a factory service
  static void registerFactory<T extends Object>(T Function() factory) {
    if (!_getIt.isRegistered<T>()) {
      _getIt.registerFactory<T>(factory);
    }
  }
  
  /// Register a factory service with a name
  static void registerFactoryNamed<T extends Object>(T Function() factory, String name) {
    if (!_getIt.isRegistered<T>(instanceName: name)) {
      _getIt.registerFactory<T>(factory, instanceName: name);
    }
  }
  
  /// Register a lazy singleton service
  static void registerLazySingleton<T extends Object>(T Function() factory) {
    if (!_getIt.isRegistered<T>()) {
      _getIt.registerLazySingleton<T>(factory);
    }
  }
  
  /// Register a lazy singleton service with a name
  static void registerLazySingletonNamed<T extends Object>(T Function() factory, String name) {
    if (!_getIt.isRegistered<T>(instanceName: name)) {
      _getIt.registerLazySingleton<T>(factory, instanceName: name);
    }
  }
  
  /// Unregister a service
  static void unregister<T extends Object>() {
    if (_getIt.isRegistered<T>()) {
      _getIt.unregister<T>();
    }
  }
  
  /// Unregister a service with a name
  static void unregisterNamed<T extends Object>(String name) {
    if (_getIt.isRegistered<T>(instanceName: name)) {
      _getIt.unregister<T>(instanceName: name);
    }
  }
  
  /// Reset all services
  static Future<void> reset() async {
    await _getIt.reset();
  }
  
  /// Get all registered services
  static bool getAllServices() {
    return _getIt.isReadySync();
  }
  
  /// Check if all services are ready
  static bool get isReady => _getIt.isReadySync();
  
  /// Wait for all services to be ready
  static Future<void> waitForReady() async {
    await _getIt.allReady();
  }
}

/// Extension on GetIt for easier access
extension GetItExtension on GetIt {
  /// Get a service with null safety
  T? getOrNull<T extends Object>() {
    try {
      return get<T>();
    } catch (e) {
      return null;
    }
  }
  
  /// Get a service with null safety and name
  T? getNamedOrNull<T extends Object>(String name) {
    try {
      return get<T>(instanceName: name);
    } catch (e) {
      return null;
    }
  }
}
