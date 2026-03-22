import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_formula_calculator/core/di/injection.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_bloc.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_event.dart';
import 'package:my_formula_calculator/features/history/presentation/bloc/history_bloc.dart';
import 'package:my_formula_calculator/features/home/presentation/screens/home_screen.dart';
import 'package:my_formula_calculator/features/history/presentation/screens/history_screen.dart';
import 'package:my_formula_calculator/features/home/presentation/screens/user_guide_screen.dart';
import 'package:my_formula_calculator/features/settings/presentation/screens/settings_screen.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/screens/formula_editor_screen.dart';
import 'package:my_formula_calculator/features/formula_calculator/presentation/screens/formula_calculator_screen.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

import 'package:my_formula_calculator/core/router/app_routes.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<HomeBloc>()..add(const HomeEvent.started()),
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.history,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              getIt<HistoryBloc>()..add(const HistoryEvent.started()),
          child: const HistoryScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.help,
        builder: (context, state) => const UserGuideScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.editor,
        builder: (context, state) {
          final formula = state.extra as Formula?;
          return FormulaEditorScreen(initialFormula: formula);
        },
      ),
      GoRoute(
        path: AppRoutes.calculator,
        builder: (context, state) {
          final extras = state.extra as Map<String, dynamic>;
          final formula = extras[AppRoutes.argFormula] as Formula;
          final isPreview = extras[AppRoutes.argIsPreview] as bool? ?? false;
          return FormulaCalculatorScreen(formula: formula, isPreview: isPreview);
        },
      ),
    ],
  );
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen(
          (dynamic _) => notifyListeners(),
        );
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}
