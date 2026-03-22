import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:my_formula_calculator/core/errors/failures.dart';
import 'package:my_formula_calculator/features/settings/domain/entities/app_settings.dart';

abstract class SettingsRepository {
  Future<Either<Failure, AppSettings>> getSettings();
  Future<Either<Failure, void>> setThemeMode(ThemeMode themeMode);
  Future<Either<Failure, void>> setGridView(bool isGridView);
  Future<Either<Failure, void>> setLastExportPath(String? lastExportPath);
}
