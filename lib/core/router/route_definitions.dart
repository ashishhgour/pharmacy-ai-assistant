/// Route definitions and navigation utilities
/// This file contains route definitions and helper methods for navigation
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'route_names.dart';

class RouteDefinitions {
  // Private constructor to prevent instantiation
  RouteDefinitions._();

  /// Get all available routes
  static List<String> get allRoutes => [
    RouteNames.splash,
    RouteNames.welcome,
    RouteNames.login,
    RouteNames.home,
    RouteNames.disclaimer,
    RouteNames.drugInfo,
    RouteNames.rejectionHelper,
    RouteNames.softwareHelp,
    RouteNames.inventoryWorkflow,
    RouteNames.patientSupport,
  ];

  /// Get public routes (accessible without authentication)
  static List<String> get publicRoutes => [
    RouteNames.splash,
    RouteNames.welcome,
    RouteNames.login,
    RouteNames.disclaimer,
  ];

  /// Get protected routes (require authentication)
  static List<String> get protectedRoutes => [
    RouteNames.home,
    RouteNames.drugInfo,
    RouteNames.rejectionHelper,
    RouteNames.softwareHelp,
    RouteNames.inventoryWorkflow,
    RouteNames.patientSupport,
  ];

  /// Check if a route is public
  static bool isPublicRoute(String route) {
    return publicRoutes.contains(route);
  }

  /// Check if a route is protected
  static bool isProtectedRoute(String route) {
    return protectedRoutes.contains(route);
  }

  /// Get route display name
  static String getRouteDisplayName(String route) {
    switch (route) {
      case RouteNames.splash:
        return 'Splash';
      case RouteNames.welcome:
        return 'Welcome';
      case RouteNames.login:
        return 'Login';
      case RouteNames.home:
        return 'Home';
      case RouteNames.disclaimer:
        return 'Disclaimer';
      case RouteNames.drugInfo:
        return 'Drug Information';
      case RouteNames.rejectionHelper:
        return 'Rejection Helper';
      case RouteNames.softwareHelp:
        return 'Software Help';
      case RouteNames.inventoryWorkflow:
        return 'Inventory Workflow';
      case RouteNames.patientSupport:
        return 'Patient Support';
      default:
        return 'Unknown';
    }
  }

  /// Get route icon
  static IconData getRouteIcon(String route) {
    switch (route) {
      case RouteNames.splash:
        return Icons.play_circle_outline;
      case RouteNames.welcome:
        return Icons.waving_hand;
      case RouteNames.login:
        return Icons.login;
      case RouteNames.home:
        return Icons.home;
      case RouteNames.disclaimer:
        return Icons.warning;
      case RouteNames.drugInfo:
        return Icons.medication;
      case RouteNames.rejectionHelper:
        return Icons.help_outline;
      case RouteNames.softwareHelp:
        return Icons.support_agent;
      case RouteNames.inventoryWorkflow:
        return Icons.inventory;
      case RouteNames.patientSupport:
        return Icons.person;
      default:
        return Icons.help;
    }
  }
}

/// Navigation helper class
class NavigationHelper {
  // Private constructor to prevent instantiation
  NavigationHelper._();

  /// Navigate to a route
  static void goTo(BuildContext context, String route) {
    context.go(route);
  }

  /// Push a route
  static void push(BuildContext context, String route) {
    context.push(route);
  }

  /// Pop current route
  static void pop(BuildContext context) {
    context.pop();
  }

  /// Pop until a specific route
  static void popUntil(BuildContext context, String route) {
    context.go(route);
  }

  /// Check if can pop
  static bool canPop(BuildContext context) {
    return context.canPop();
  }

  /// Navigate to home
  static void goToHome(BuildContext context) {
    context.go(RouteNames.home);
  }

  /// Navigate to login
  static void goToLogin(BuildContext context) {
    context.go(RouteNames.login);
  }

  /// Navigate to welcome
  static void goToWelcome(BuildContext context) {
    context.go(RouteNames.welcome);
  }

  /// Navigate to disclaimer
  static void goToDisclaimer(BuildContext context) {
    context.push(RouteNames.disclaimer);
  }

  /// Navigate to drug info
  static void goToDrugInfo(BuildContext context) {
    context.go(RouteNames.drugInfo);
  }

  /// Navigate to rejection helper
  static void goToRejectionHelper(BuildContext context) {
    context.go(RouteNames.rejectionHelper);
  }

  /// Navigate to software help
  static void goToSoftwareHelp(BuildContext context) {
    context.go(RouteNames.softwareHelp);
  }

  /// Navigate to inventory workflow
  static void goToInventoryWorkflow(BuildContext context) {
    context.go(RouteNames.inventoryWorkflow);
  }

  /// Navigate to patient support
  static void goToPatientSupport(BuildContext context) {
    context.go(RouteNames.patientSupport);
  }
}
