import 'package:flutter/material.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_formula_calculator/core/errors/failures.dart';
import 'package:my_formula_calculator/features/settings/domain/entities/app_settings.dart';
import 'package:my_formula_calculator/features/settings/domain/repositories/settings_repository.dart';

@LazySingleton(as: SettingsRepository)
class PreferencesSettingsRepository implements SettingsRepository {
  final SharedPreferences _prefs;

  static const _themeModeKey = 'theme_mode';
  static const _gridViewKey = 'is_grid_view';
  static const _lastExportPathKey = 'last_export_path';

  PreferencesSettingsRepository(this._prefs);

  @override
  Future<Either<Failure, AppSettings>> getSettings() async {
    try {
      final themeIndex = _prefs.getInt(_themeModeKey) ?? ThemeMode.system.index;
      final themeMode = ThemeMode.values[themeIndex];
      final isGridView = _prefs.getBool(_gridViewKey) ?? false;
      final lastExportPath = _prefs.getString(_lastExportPathKey);
      return Right(AppSettings(
        themeMode: themeMode,
        isGridView: isGridView,
        lastExportPath: lastExportPath,
      ));
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> setThemeMode(ThemeMode themeMode) async {
    try {
      await _prefs.setInt(_themeModeKey, themeMode.index);
      return const Right(null);
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> setGridView(bool isGridView) async {
    try {
      await _prefs.setBool(_gridViewKey, isGridView);
      return const Right(null);
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> setLastExportPath(String? lastExportPath) async {
    try {
      if (lastExportPath == null) {
        await _prefs.remove(_lastExportPathKey);
      } else {
        await _prefs.setString(_lastExportPathKey, lastExportPath);
      }
      return const Right(null);
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }
}
