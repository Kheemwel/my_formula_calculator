import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_formula_calculator/core/constants/app_spacing.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';
import 'package:my_formula_calculator/core/constants/app_constants.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/settings_event.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/settings_state.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/data_management/data_management_bloc.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/data_management/data_management_event.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/data_management/data_management_state.dart';
import 'package:get_it/get_it.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDialogShowing = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return BlocProvider(
      create: (context) => GetIt.instance<DataManagementBloc>(),
      child: BlocListener<DataManagementBloc, DataManagementState>(
        listener: (context, state) {
          state.whenOrNull(
            loading: (current, total, message) {
              if (total != null && !_isDialogShowing) {
                _showProgressDialog(context, message);
              }
            },
            success: (message) {
              _dismissProgressDialog();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: colorScheme.primary,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            failure: (message) {
              _dismissProgressDialog();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(message),
                  backgroundColor: colorScheme.error,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          );
        },
        child: Scaffold(
          appBar: AppBar(title: const Text(AppStrings.settings), centerTitle: true),
          body: ListView(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
            children: [
              _buildSectionHeader(context, AppStrings.preferences),
              BlocBuilder<SettingsBloc, SettingsState>(
                builder: (context, state) {
                  final currentMode = state.maybeMap(
                    loaded: (s) => s.themeMode,
                    orElse: () => ThemeMode.system,
                  );

                  return ListTile(
                    leading: const Icon(Icons.brightness_6_outlined),
                    title: const Text(AppStrings.themeMode),
                    subtitle: Text(_getThemeModeName(currentMode)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _showThemeModeBottomSheet(context, currentMode),
                  );
                },
              ),
              const Divider(height: 1, indent: 16, endIndent: 16),
              
              _buildSectionHeader(context, AppStrings.dataManagement),
              Builder(
                builder: (context) => Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.upload_file_outlined),
                      title: const Text(AppStrings.importFormulas),
                      subtitle: const Text(AppStrings.importExportSub),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.read<DataManagementBloc>().add(const DataManagementEvent.importRequested()),
                    ),
                    ListTile(
                      leading: const Icon(Icons.download_for_offline_outlined),
                      title: const Text(AppStrings.exportFormulas),
                      subtitle: const Text(AppStrings.importExportSub),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.read<DataManagementBloc>().add(const DataManagementEvent.exportRequested()),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, indent: 16, endIndent: 16),

              _buildSectionHeader(context, AppStrings.about),
              const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text(AppStrings.version),
                trailing: Text(AppConstants.appVersion),
              ),
              AppSpacing.hXXL,
              Center(
                child: Text(
                  AppStrings.appName,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.outline,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showProgressDialog(BuildContext context, String title) {
    if (_isDialogShowing) return;
    _isDialogShowing = true;

    unawaited(showDialog(
      context: context,
      barrierDismissible: false,
      routeSettings: const RouteSettings(name: 'progress_dialog'),
      builder: (dialogContext) {
        return BlocBuilder<DataManagementBloc, DataManagementState>(
          bloc: context.read<DataManagementBloc>(),
          builder: (context, state) {
            return state.maybeWhen(
              loading: (current, total, message) {
                final progress = (total != null && total > 0) ? (current ?? 0) / total : 0.0;
                return AlertDialog(
                  title: Text(message),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      LinearProgressIndicator(value: progress > 0 ? progress : null),
                      if (total != null) ...[
                        const SizedBox(height: AppSpacing.m),
                        Text('$current / $total ${AppStrings.formulasImported}'),
                      ],
                    ],
                  ),
                );
              },
              orElse: () => const SizedBox.shrink(),
            );
          },
        );
      },
    ).then((_) => _isDialogShowing = false));
  }

  void _dismissProgressDialog() {
    if (_isDialogShowing) {
      Navigator.of(context, rootNavigator: true).pop();
      _isDialogShowing = false;
    }
  }

  String _getThemeModeName(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.system:
        return AppStrings.themeSystem;
      case ThemeMode.light:
        return AppStrings.themeLight;
      case ThemeMode.dark:
        return AppStrings.themeDark;
    }
  }

  void _showThemeModeBottomSheet(BuildContext context, ThemeMode currentMode) {
    unawaited(showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.m, 0, AppSpacing.m, AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.l),
                child: Text(
                  AppStrings.selectThemeMode,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: SegmentedButton<ThemeMode>(
                  segments: [
                    const ButtonSegment<ThemeMode>(
                      value: ThemeMode.system,
                      label: Text(AppStrings.themeSystemShort),
                      icon: Icon(Icons.brightness_auto_outlined),
                    ),
                    const ButtonSegment<ThemeMode>(
                      value: ThemeMode.light,
                      label: Text(AppStrings.themeLight),
                      icon: Icon(Icons.light_mode_outlined),
                    ),
                    const ButtonSegment<ThemeMode>(
                      value: ThemeMode.dark,
                      label: Text(AppStrings.themeDark),
                      icon: Icon(Icons.dark_mode_outlined),
                    ),
                  ],
                  selected: {currentMode},
                  onSelectionChanged: (Set<ThemeMode> newSelection) {
                    context.read<SettingsBloc>().add(
                      SettingsEvent.themeModeChanged(newSelection.first),
                    );
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.xxl, AppSpacing.l, AppSpacing.s),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
