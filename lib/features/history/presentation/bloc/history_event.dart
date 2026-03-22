part of 'history_bloc.dart';

@freezed
class HistoryEvent with _$HistoryEvent {
  const factory HistoryEvent.started() = Started;
  const factory HistoryEvent.refreshRequested() = RefreshRequested;
  const factory HistoryEvent.deleteRequested(String id) = DeleteRequested;
  const factory HistoryEvent.clearHistoryRequested() = ClearHistoryRequested;
  const factory HistoryEvent.historyUpdated(List<Calculation> history) = HistoryUpdated;
}
