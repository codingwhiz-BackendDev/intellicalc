import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/calculator/presentation/screens/calculator_screen.dart';
import '../features/history/presentation/screens/history_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../features/converter/presentation/screens/converter_screen.dart';
import '../features/graph/presentation/screens/graph_screen.dart';

/// App router configuration using GoRouter
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/',
        name: 'calculator',
        builder: (context, state) => const CalculatorScreen(),
      ),
      GoRoute(
        path: '/history',
        name: 'history',
        builder: (context, state) => const HistoryScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/converter',
        name: 'converter',
        builder: (context, state) => const ConverterScreen(),
      ),
      GoRoute(
        path: '/graph',
        name: 'graph',
        builder: (context, state) => const GraphScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
}
