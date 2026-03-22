import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_formula_calculator/core/di/injection.dart';
import 'package:my_formula_calculator/core/theme/app_theme.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/settings_event.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/settings_state.dart';
import 'package:my_formula_calculator/core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Setup Dependency Injection
  await configureDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<SettingsBloc>()..add(const SettingsEvent.started()),
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, settingsState) {
          final themeMode = settingsState.maybeMap(
            loaded: (s) => s.themeMode,
            orElse: () => ThemeMode.system,
          );

          return MaterialApp.router(
            routerConfig: AppRouter.router,
            title: AppStrings.appName,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
          );
        },
      ),
    );
  }
}
