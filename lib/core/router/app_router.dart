import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../presentation/providers/auth/auth_provider.dart';
import '../../presentation/screens/splash_screen.dart';
import '../../presentation/screens/welcome_screen.dart';
import '../../presentation/screens/login_screen.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/disclaimer_screen.dart';
import '../../presentation/screens/modules/drug_info_screen.dart';
import '../../presentation/screens/modules/rejection_helper_screen.dart';
import '../../presentation/screens/modules/software_help_screen.dart';
import '../../presentation/screens/modules/inventory_workflow_screen.dart';
import '../../presentation/screens/modules/patient_support_screen.dart';
import 'route_names.dart';

class AppRouter {
  static final GoRouter _router = GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: true,
    routes: _routes,
    redirect: _redirectLogic,
    errorBuilder: (context, state) => const ErrorScreen(),
  );

  static GoRouter get router => _router;

  static final List<RouteBase> _routes = [
    // Splash Screen
    GoRoute(
      path: RouteNames.splash,
      name: 'splash',
      builder: (context, state) => const SplashScreen(),
    ),

    // Welcome Screen
    GoRoute(
      path: RouteNames.welcome,
      name: 'welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),

    // Login Screen
    GoRoute(
      path: RouteNames.login,
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),

    // Home Screen
    GoRoute(
      path: RouteNames.home,
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),

    // Disclaimer Screen
    GoRoute(
      path: RouteNames.disclaimer,
      name: 'disclaimer',
      builder: (context, state) => const DisclaimerScreen(),
    ),

    // Module Screens
    GoRoute(
      path: RouteNames.drugInfo,
      name: 'drug-info',
      builder: (context, state) => const DrugInfoScreen(),
    ),
    GoRoute(
      path: RouteNames.rejectionHelper,
      name: 'rejection-helper',
      builder: (context, state) => const RejectionHelperScreen(),
    ),
    GoRoute(
      path: RouteNames.softwareHelp,
      name: 'software-help',
      builder: (context, state) => const SoftwareHelpScreen(),
    ),
    GoRoute(
      path: RouteNames.inventoryWorkflow,
      name: 'inventory-workflow',
      builder: (context, state) => const InventoryWorkflowScreen(),
    ),
    GoRoute(
      path: RouteNames.patientSupport,
      name: 'patient-support',
      builder: (context, state) => const PatientSupportScreen(),
    ),
  ];

  static String? _redirectLogic(BuildContext context, GoRouterState state) {
    try {
      final authProvider = context.read<AuthProvider>();
      final isLoggedIn = authProvider.isLoggedIn;
      final currentPath = state.uri.path;

      // Allow splash screen without authentication
      if (currentPath == RouteNames.splash) {
        return null;
      }

      // Allow welcome screen without authentication
      if (currentPath == RouteNames.welcome) {
        return null;
      }

      // Allow disclaimer screen without authentication
      if (currentPath == RouteNames.disclaimer) {
        return null;
      }

      // Redirect to login if not authenticated and trying to access protected routes
      if (!isLoggedIn && currentPath != RouteNames.login) {
        return RouteNames.login;
      }

      // Redirect to home if authenticated and trying to access login
      if (isLoggedIn && currentPath == RouteNames.login) {
        return RouteNames.home;
      }

      return null;
    } catch (e) {
      // If there's an error reading auth state, redirect to login
      return RouteNames.login;
    }
  }
}

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red),
            SizedBox(height: 16),
            Text('Page not found', style: TextStyle(fontSize: 24)),
            SizedBox(height: 8),
            Text(
              'The page you are looking for does not exist.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}


