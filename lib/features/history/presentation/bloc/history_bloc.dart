import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/calculation.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';

part 'history_event.dart';
part 'history_state.dart';
part 'history_bloc.freezed.dart';

@injectable
class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final FormulaRepository _formulaRepository;
  StreamSubscription? _historySubscription;

  HistoryBloc(this._formulaRepository) : super(const HistoryState.initial()) {
    on<Started>(_onStarted);
    on<HistoryUpdated>(_onHistoryUpdated);
    on<RefreshRequested>(_onRefreshRequested);
    on<DeleteRequested>(_onDeleteRequested);
    on<ClearHistoryRequested>(_onClearHistoryRequested);
  }

  Future<void> _onStarted(Started event, Emitter<HistoryState> emit) async {
    emit(const HistoryState.loading());
    await _historySubscription?.cancel();
    _historySubscription = _formulaRepository.watchCalculationHistory().listen((result) {
      result.fold(
        (failure) => add(const HistoryEvent.historyUpdated([])),
        (history) => add(HistoryEvent.historyUpdated(history)),
      );
    });
  }

  void _onHistoryUpdated(HistoryUpdated event, Emitter<HistoryState> emit) {
    emit(HistoryState.success(event.history));
  }

  Future<void> _onRefreshRequested(RefreshRequested event, Emitter<HistoryState> emit) async {
    add(const HistoryEvent.started());
  }

  Future<void> _onDeleteRequested(DeleteRequested event, Emitter<HistoryState> emit) async {
    final result = await _formulaRepository.deleteCalculation(event.id);
    result.fold(
      (failure) => emit(HistoryState.failure(failure.message)),
      (_) => {}, // Stream will update automatically
    );
  }

  Future<void> _onClearHistoryRequested(ClearHistoryRequested event, Emitter<HistoryState> emit) async {
    final result = await _formulaRepository.clearCalculationHistory();
    result.fold(
      (failure) => emit(HistoryState.failure(failure.message)),
      (_) => {}, // Stream will update automatically
    );
  }

  @override
  Future<void> close() async {
    await _historySubscription?.cancel();
    return super.close();
  }
}
