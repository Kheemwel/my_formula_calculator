import 'package:freezed_annotation/freezed_annotation.dart';

part 'data_management_state.freezed.dart';

@freezed
class DataManagementState with _$DataManagementState {
  const factory DataManagementState.initial() = Initial;
  const factory DataManagementState.loading({
    int? current,
    int? total,
    @Default('Processing...') String message,
  }) = Loading;
  const factory DataManagementState.success(String message) = Success;
  const factory DataManagementState.failure(String message) = Failure;
}
