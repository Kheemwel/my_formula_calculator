import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_bloc.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_event.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_state.dart';

class MockFormulaRepository extends Mock implements FormulaRepository {}

void main() {
  late HomeBloc homeBloc;
  late MockFormulaRepository mockFormulaRepository;

  final tFormulas = [
    Formula(
      id: '1',
      title: 'Z Formula',
      emoji: '🍎',
      createdAt: DateTime(2023, 1, 1),
      lastModified: DateTime(2023, 1, 1),
      isFavorite: false,
    ),
    Formula(
      id: '2',
      title: 'B Formula',
      emoji: '🍌',
      createdAt: DateTime(2023, 1, 2),
      lastModified: DateTime(2023, 1, 2),
      isFavorite: true,
    ),
    Formula(
      id: '3',
      title: 'A Formula',
      emoji: '🍒',
      createdAt: DateTime(2023, 1, 3),
      lastModified: DateTime(2023, 1, 3),
      isFavorite: true,
    ),
  ];

  setUp(() {
    mockFormulaRepository = MockFormulaRepository();
    homeBloc = HomeBloc(mockFormulaRepository);
  });

  tearDown(() async {
    await homeBloc.close();
  });

  test('initial state should be HomeState.initial()', () {
    expect(homeBloc.state, const HomeState.initial());
  });

  blocTest<HomeBloc, HomeState>(
    'starts watching formulas when Started event is added',
    build: () {
      when(() => mockFormulaRepository.watchFormulas())
          .thenAnswer((_) => Stream.value(Right(tFormulas)));
      return homeBloc;
    },
    act: (bloc) => bloc.add(const HomeEvent.started()),
    expect: () => [
      const HomeState.loading(),
      HomeState.loaded(
        allFormulas: tFormulas,
        displayedFormulas: [tFormulas[2], tFormulas[1], tFormulas[0]],
        searchQuery: '',
        sortBy: SortOption.dateCreated,
        isGridView: true,
      ),
    ],
    verify: (_) {
      verify(() => mockFormulaRepository.watchFormulas()).called(1);
    },
  );

  blocTest<HomeBloc, HomeState>(
    'emits [Loaded] with updated formulas when FormulasUpdated is added',
    build: () => homeBloc,
    act: (bloc) => bloc.add(HomeEvent.formulasUpdated(tFormulas)),
    expect: () => [
      HomeState.loaded(
        allFormulas: tFormulas,
        displayedFormulas: [tFormulas[2], tFormulas[1], tFormulas[0]],
        searchQuery: '',
        sortBy: SortOption.dateCreated,
        isGridView: true,
      ),
    ],
  );

  blocTest<HomeBloc, HomeState>(
    'emits [Loaded] with filtered formulas when SearchQueryChanged is added',
    build: () => homeBloc,
    seed: () => HomeState.loaded(
      allFormulas: tFormulas,
      displayedFormulas: [tFormulas[2], tFormulas[1], tFormulas[0]],
      searchQuery: '',
      sortBy: SortOption.dateCreated,
      isGridView: true,
    ),
    act: (bloc) => bloc.add(const HomeEvent.searchQueryChanged('Z Formula')),
    wait: const Duration(milliseconds: 600),
    expect: () => [
      HomeState.loaded(
        allFormulas: tFormulas,
        displayedFormulas: [tFormulas[0]],
        searchQuery: 'Z Formula',
        sortBy: SortOption.dateCreated,
        isGridView: true,
      ),
    ],
  );

  blocTest<HomeBloc, HomeState>(
    'emits [Loaded] with sorted formulas when SortByChanged is added (Alphabetical)',
    build: () => homeBloc,
    seed: () => HomeState.loaded(
      allFormulas: tFormulas,
      displayedFormulas: [tFormulas[2], tFormulas[1], tFormulas[0]],
      searchQuery: '',
      sortBy: SortOption.dateCreated,
      isGridView: true,
    ),
    act: (bloc) => bloc.add(const HomeEvent.sortByChanged(SortOption.alphabetical)),
    expect: () => [
      HomeState.loaded(
        allFormulas: tFormulas,
        displayedFormulas: [tFormulas[2], tFormulas[1], tFormulas[0]],
        searchQuery: '',
        sortBy: SortOption.alphabetical,
        isGridView: true,
      ),
    ],
  );

  blocTest<HomeBloc, HomeState>(
    'calls deleteFormula on repository when DeleteRequested is added',
    build: () {
      when(() => mockFormulaRepository.deleteFormula(any()))
          .thenAnswer((_) async => const Right(null));
      return homeBloc;
    },
    act: (bloc) => bloc.add(const HomeEvent.deleteRequested('1')),
    verify: (_) {
      verify(() => mockFormulaRepository.deleteFormula('1')).called(1);
    },
  );

  blocTest<HomeBloc, HomeState>(
    'calls toggleFavorite on repository when FavoriteToggled is added',
    build: () {
      when(() => mockFormulaRepository.toggleFavorite(any(), any()))
          .thenAnswer((_) async => const Right(null));
      return homeBloc;
    },
    act: (bloc) => bloc.add(const HomeEvent.favoriteToggled('1', true)),
    verify: (_) {
      verify(() => mockFormulaRepository.toggleFavorite('1', true)).called(1);
    },
  );
}
