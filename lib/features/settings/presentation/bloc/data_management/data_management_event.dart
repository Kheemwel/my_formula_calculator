import 'package:freezed_annotation/freezed_annotation.dart';

part 'data_management_event.freezed.dart';

@freezed
class DataManagementEvent with _$DataManagementEvent {
  const factory DataManagementEvent.importRequested() = ImportRequested;
  const factory DataManagementEvent.exportRequested() = ExportRequested;
}
