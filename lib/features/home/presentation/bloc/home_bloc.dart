import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:stream_transform/stream_transform.dart';
import 'package:my_formula_calculator/core/constants/app_constants.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_event.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_state.dart';

/// A transformer that debounces events to prevent rapid execution of search or refresh.
EventTransformer<E> _debounce<E>(Duration duration) {
  return (events, mapper) => events.debounce(duration).switchMap(mapper);
}

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final FormulaRepository _formulaRepository;
  StreamSubscription? _formulasSubscription;

  HomeBloc(this._formulaRepository) : super(const HomeState.initial()) {
    on<Started>(_onStarted);
    on<FormulasUpdated>(_onFormulasUpdated);
    on<SearchQueryChanged>(
      _onSearchQueryChanged,
      transformer: _debounce(AppConstants.searchDebounceDuration),
    );
    on<SortByChanged>(_onSortByChanged);
    on<RefreshRequested>(_onRefreshRequested);
    on<DeleteRequested>(_onDeleteRequested);
    on<FavoriteToggled>(_onFavoriteToggled);
    on<ViewModeToggled>(_onViewModeToggled);
  }

  Future<void> _onStarted(Started event, Emitter<HomeState> emit) async {
    emit(const HomeState.loading());
    await _formulasSubscription?.cancel();
    _formulasSubscription = _formulaRepository.watchFormulas().listen((result) {
      result.fold(
        (failure) => add(const HomeEvent.formulasUpdated([])), // Or handle error
        (formulas) => add(HomeEvent.formulasUpdated(formulas)),
      );
    });
  }

  void _onFormulasUpdated(FormulasUpdated event, Emitter<HomeState> emit) {
    state.maybeMap(
      loaded: (state) {
        _emitSortedAndFiltered(
          emit,
          event.formulas,
          state.searchQuery,
          state.sortBy,
          state.isGridView,
        );
      },
      orElse: () {
        _emitSortedAndFiltered(
          emit,
          event.formulas,
          '',
          SortOption.dateCreated,
          true,
        );
      },
    );
  }

  void _onSearchQueryChanged(
    SearchQueryChanged event,
    Emitter<HomeState> emit,
  ) {
    state.maybeMap(
      loaded: (state) {
        _emitSortedAndFiltered(emit, state.allFormulas, event.query, state.sortBy, state.isGridView);
      },
      orElse: () {},
    );
  }

  void _onSortByChanged(
    SortByChanged event,
    Emitter<HomeState> emit,
  ) {
    state.maybeMap(
      loaded: (state) {
        _emitSortedAndFiltered(emit, state.allFormulas, state.searchQuery, event.sortBy, state.isGridView);
      },
      orElse: () {},
    );
  }

  Future<void> _onRefreshRequested(
    RefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    // With reactive streams, refresh is often redundant, but we can re-subscribe if needed.
    add(const HomeEvent.started());
  }

  void _emitSortedAndFiltered(
    Emitter<HomeState> emit,
    List<Formula> allFormulas,
    String query,
    SortOption sortBy,
    bool isGridView,
  ) {
    // 1. Filter based on search query
    final lowercaseQuery = query.toLowerCase();
    final filtered = allFormulas.where((f) {
      if (lowercaseQuery.isEmpty) return true;
      return f.title.toLowerCase().contains(lowercaseQuery) ||
          f.description.toLowerCase().contains(lowercaseQuery);
    }).toList();

    // 2. Split into favorites and standard to implement two-tier sorting
    final favorites = filtered.where((f) => f.isFavorite).toList();
    final standard = filtered.where((f) => !f.isFavorite).toList();

    _sortList(favorites, sortBy);
    _sortList(standard, sortBy);

    emit(HomeState.loaded(
      allFormulas: allFormulas,
      displayedFormulas: [...favorites, ...standard],
      searchQuery: query,
      sortBy: sortBy,
      isGridView: isGridView,
    ));
  }

  void _onViewModeToggled(ViewModeToggled event, Emitter<HomeState> emit) {
    state.maybeMap(
      loaded: (state) {
        emit(state.copyWith(isGridView: !state.isGridView));
      },
      orElse: () {},
    );
  }

  Future<void> _onDeleteRequested(
    DeleteRequested event,
    Emitter<HomeState> emit,
  ) async {
    final result = await _formulaRepository.deleteFormula(event.id);
    result.fold(
      (failure) => emit(HomeState.failure(failure.message)),
      (_) {
        // No need to manually update state; stream will emit new list
      },
    );
  }

  Future<void> _onFavoriteToggled(
    FavoriteToggled event,
    Emitter<HomeState> emit,
  ) async {
    final result = await _formulaRepository.toggleFavorite(event.id, event.isFavorite);
    result.fold(
      (failure) => emit(HomeState.failure(failure.message)),
      (_) {
        // No need to manually update state; stream will emit new list
      },
    );
  }

  @override
  Future<void> close() async {
    await _formulasSubscription?.cancel();
    return super.close();
  }

  void _sortList(List<Formula> list, SortOption sortBy) {
    switch (sortBy) {
      case SortOption.alphabetical:
        list.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
        break;
      case SortOption.dateCreated:
        list.sort((a, b) => b.createdAt.compareTo(a.createdAt)); // Newest first
        break;
      case SortOption.lastModified:
        list.sort((a, b) => b.lastModified.compareTo(a.lastModified)); // Newest first
        break;
    }
  }
}
