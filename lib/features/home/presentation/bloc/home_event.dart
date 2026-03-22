import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';

part 'home_event.freezed.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.started() = Started;
  const factory HomeEvent.searchQueryChanged(String query) = SearchQueryChanged;
  const factory HomeEvent.sortByChanged(SortOption sortBy) = SortByChanged;
  const factory HomeEvent.refreshRequested() = RefreshRequested;
  const factory HomeEvent.deleteRequested(String id) = DeleteRequested;
  const factory HomeEvent.favoriteToggled(String id, bool isFavorite) = FavoriteToggled;
  const factory HomeEvent.viewModeToggled() = ViewModeToggled;
  const factory HomeEvent.formulasUpdated(List<Formula> formulas) = FormulasUpdated;
}

enum SortOption { alphabetical, dateCreated, lastModified }
