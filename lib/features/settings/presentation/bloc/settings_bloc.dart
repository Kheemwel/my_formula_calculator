import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:my_formula_calculator/features/settings/domain/repositories/settings_repository.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/settings_event.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/settings_state.dart';

@injectable
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository _settingsRepository;

  SettingsBloc(this._settingsRepository) : super(const SettingsState.initial()) {
    on<Started>(_onStarted);
    on<ThemeModeChanged>(_onThemeModeChanged);
  }

  Future<void> _onStarted(Started event, Emitter<SettingsState> emit) async {
    final result = await _settingsRepository.getSettings();
    result.fold(
      (failure) => emit(const SettingsState.loaded(themeMode: ThemeMode.system)),
      (settings) => emit(SettingsState.loaded(themeMode: settings.themeMode)),
    );
  }

  Future<void> _onThemeModeChanged(ThemeModeChanged event, Emitter<SettingsState> emit) async {
    await _settingsRepository.setThemeMode(event.themeMode);
    emit(SettingsState.loaded(themeMode: event.themeMode));
  }
}
