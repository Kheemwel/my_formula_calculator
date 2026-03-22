import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';
import 'package:my_formula_calculator/features/settings/domain/entities/app_settings.dart';
import 'package:my_formula_calculator/features/settings/domain/repositories/settings_repository.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/data_management/data_management_bloc.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/data_management/data_management_event.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/data_management/data_management_state.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';

class MockFormulaRepository extends Mock implements FormulaRepository {}
class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late DataManagementBloc dataManagementBloc;
  late MockFormulaRepository mockFormulaRepository;
  late MockSettingsRepository mockSettingsRepository;

  final tFormulas = [
    Formula(
      id: '1',
      title: 'Test Formula',
      emoji: '🧪',
      createdAt: DateTime(2023, 1, 1),
      lastModified: DateTime(2023, 1, 1),
      isFavorite: false,
    ),
  ];

  setUp(() {
    mockFormulaRepository = MockFormulaRepository();
    mockSettingsRepository = MockSettingsRepository();
    
    when(() => mockSettingsRepository.getSettings())
        .thenAnswer((_) async => const Right(AppSettings()));

    dataManagementBloc = DataManagementBloc(mockFormulaRepository, mockSettingsRepository);
  });

  tearDown(() async {
    await dataManagementBloc.close();
  });

  group('DataManagementBloc', () {
    test('initial state should be DataManagementState.initial()', () {
      expect(dataManagementBloc.state, const DataManagementState.initial());
    });

    group('ExportRequested', () {
      blocTest<DataManagementBloc, DataManagementState>(
        'emits [Loading, Failure] when repository returns empty list',
        build: () {
          when(() => mockFormulaRepository.getFormulas())
              .thenAnswer((_) async => const Right([]));
          return dataManagementBloc;
        },
        act: (bloc) => bloc.add(const DataManagementEvent.exportRequested()),
        expect: () => [
          const DataManagementState.loading(message: AppStrings.exportingFormulasTitle),
          const DataManagementState.failure(AppStrings.noFormulasFoundToExport),
        ],
        verify: (_) {
          verify(() => mockFormulaRepository.getFormulas()).called(1);
        },
      );

      blocTest<DataManagementBloc, DataManagementState>(
        'fetches formulas from repository when export is requested with formulas present',
        build: () {
          when(() => mockFormulaRepository.getFormulas())
              .thenAnswer((_) async => Right(tFormulas));
          return dataManagementBloc;
        },
        act: (bloc) => bloc.add(const DataManagementEvent.exportRequested()),
        verify: (_) {
          verify(() => mockFormulaRepository.getFormulas()).called(1);
        },
      );

      // Note: Full export success test would require mocking FileSaver,
      // which is a singleton and requires a wrapper for clean unit testing.
    });

    group('ImportRequested', () {
      // Note: Import test requires mocking FilePicker, which is static.
      // This is usually done by wrapping FilePicker in a service and injecting it.
    });
  });
}
