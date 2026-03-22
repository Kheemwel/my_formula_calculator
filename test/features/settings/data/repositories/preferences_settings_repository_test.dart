import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_formula_calculator/features/settings/data/repositories/preferences_settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  late PreferencesSettingsRepository repository;
  late MockSharedPreferences mockSharedPreferences;

  setUp(() {
    mockSharedPreferences = MockSharedPreferences();
    repository = PreferencesSettingsRepository(mockSharedPreferences);
  });

  group('getSettings', () {
    test('should return settings from SharedPreferences', () async {
      // arrange
      when(() => mockSharedPreferences.getInt(any())).thenReturn(ThemeMode.dark.index);
      when(() => mockSharedPreferences.getBool(any())).thenReturn(true);

      // act
      final result = await repository.getSettings();

      // assert
      result.fold((_) => fail('Should be Right'), (settings) {
        expect(settings.themeMode, ThemeMode.dark);
        expect(settings.isGridView, true);
      });
    });

    test(
      'should return default settings when SharedPreferences is empty',
      () async {
        // arrange
        when(() => mockSharedPreferences.getInt(any())).thenReturn(null);
        when(() => mockSharedPreferences.getBool(any())).thenReturn(null);

        // act
        final result = await repository.getSettings();

        // assert
        result.fold((_) => fail('Should be Right'), (settings) {
          expect(settings.themeMode, ThemeMode.system);
          expect(settings.isGridView, false);
        });
      },
    );
  });

  group('setThemeMode', () {
    test('should call setInt on SharedPreferences', () async {
      // arrange
      when(
        () => mockSharedPreferences.setInt(any(), any()),
      ).thenAnswer((_) async => true);

      // act
      final result = await repository.setThemeMode(ThemeMode.dark);

      // assert
      expect(result.isRight(), true);
      verify(
        () => mockSharedPreferences.setInt('theme_mode', ThemeMode.dark.index),
      ).called(1);
    });
  });

  group('setGridView', () {
    test('should call setBool on SharedPreferences', () async {
      // arrange
      when(
        () => mockSharedPreferences.setBool(any(), any()),
      ).thenAnswer((_) async => true);

      // act
      final result = await repository.setGridView(true);

      // assert
      expect(result.isRight(), true);
      verify(
        () => mockSharedPreferences.setBool('is_grid_view', true),
      ).called(1);
    });
  });
}
