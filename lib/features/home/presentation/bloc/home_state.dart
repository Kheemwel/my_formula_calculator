import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_event.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = Initial;
  const factory HomeState.loading() = Loading;
  const factory HomeState.loaded({
    required List<Formula> allFormulas,
    required List<Formula> displayedFormulas,
    @Default('') String searchQuery,
    @Default(SortOption.dateCreated) SortOption sortBy,
    @Default(false) bool isGridView,
  }) = Loaded;
  const factory HomeState.failure(String message) = Failure;
}
