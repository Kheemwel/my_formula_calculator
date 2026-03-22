import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';
import 'package:my_formula_calculator/features/settings/domain/repositories/settings_repository.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/data_management/data_management_event.dart';
import 'package:my_formula_calculator/features/settings/presentation/bloc/data_management/data_management_state.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';

@injectable
class DataManagementBloc extends Bloc<DataManagementEvent, DataManagementState> {
  final FormulaRepository _formulaRepository;
  final SettingsRepository _settingsRepository;
  final _uuid = const Uuid();

  DataManagementBloc(
    this._formulaRepository,
    this._settingsRepository,
  ) : super(const DataManagementState.initial()) {
    on<ExportRequested>(_onExportRequested);
    on<ImportRequested>(_onImportRequested);
  }

  Future<void> _onExportRequested(ExportRequested event, Emitter<DataManagementState> emit) async {
    emit(const DataManagementState.loading(message: AppStrings.exportingFormulasTitle));

    final result = await _formulaRepository.getFormulas();
    await result.fold(
      (failure) async {
        emit(DataManagementState.failure('${AppStrings.exportFailed}${failure.message}'));
      },
      (formulas) async {
        try {
          if (formulas.isEmpty) {
            emit(const DataManagementState.failure(AppStrings.noFormulasFoundToExport));
            return;
          }

          final jsonList = formulas.map((f) => f.toJson()).toList();
          final jsonString = const JsonEncoder.withIndent('  ').convert(jsonList);
          final bytes = Uint8List.fromList(utf8.encode(jsonString));

          final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
          final defaultFileName = '${AppStrings.backupFilenamePrefix}$timestamp.json';

          // Get the last export directory from settings
          final settingsResult = await _settingsRepository.getSettings();
          String? initialDirectory;
          settingsResult.fold((_) => null, (s) => initialDirectory = s.lastExportPath);

          // Use FilePicker for a "Save As" experience
          final outputPath = await FilePicker.platform.saveFile(
            dialogTitle: AppStrings.selectBackupDestination,
            fileName: defaultFileName,
            initialDirectory: initialDirectory,
            type: FileType.custom,
            allowedExtensions: ['json'],
            bytes: bytes,
          );

          if (outputPath == null) {
            // User cancelled the dialog
            emit(const DataManagementState.initial());
            return;
          }

          // On Android/iOS, saveFile already handles writing the bytes.
          // On Desktop, if bytes were provided, it should also be handled by file_picker.
          // However, we'll keep the manual write for Desktop as a fallback if needed,
          // but skip it for Android/iOS because the outputPath might be a URI (SAF).
          if (!Platform.isAndroid && !Platform.isIOS) {
            final file = File(outputPath);
            await file.writeAsBytes(bytes);
          }

          // Save the parent directory for next time
          final lastDirectory = p.dirname(outputPath);
          await _settingsRepository.setLastExportPath(lastDirectory);

          emit(const DataManagementState.success(AppStrings.exportSuccess));
        } catch (e) {
          emit(DataManagementState.failure('${AppStrings.exportFailed}${e.toString()}'));
        }
      },
    );
  }

  Future<void> _onImportRequested(ImportRequested event, Emitter<DataManagementState> emit) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        withData: true,
      );

      if (result == null || result.files.isEmpty) {
        return;
      }

      final file = result.files.first;
      final bytes = file.bytes;
      if (bytes == null) {
        emit(const DataManagementState.failure(AppStrings.failedToReadFileData));
        return;
      }

      final jsonString = utf8.decode(bytes);
      final List<dynamic> rawList = jsonDecode(jsonString);
      final formulasToImport = rawList.map((j) => Formula.fromJson(j)).toList();

      if (formulasToImport.isEmpty) {
        emit(const DataManagementState.failure(AppStrings.noFormulasInFile));
        return;
      }

      var successCount = 0;
      final total = formulasToImport.length;

      for (var i = 0; i < total; i++) {
        final formula = formulasToImport[i];
        emit(DataManagementState.loading(
          current: i + 1,
          total: total,
          message: '${AppStrings.importingProgressPrefix}${i + 1}${AppStrings.importingProgressOf}$total...',
        ));

        // Import as a copy
        final importedFormula = formula.copyWith(
          id: _uuid.v4(),
          title: '${formula.title} (Copy)',
          createdAt: DateTime.now(),
          lastModified: DateTime.now(),
          isFavorite: false, // Reset favorite for imported copies
        );

        final saveResult = await _formulaRepository.saveFormula(importedFormula);
        saveResult.fold(
          (failure) => null, // Continue with next if one fails
          (_) => successCount++,
        );
      }

      emit(DataManagementState.success('${AppStrings.successfullyImported}$successCount${AppStrings.importingProgressOf}$total formulas.'));
    } catch (e) {
      emit(DataManagementState.failure('${AppStrings.importError}: ${e.toString()}'));
    }
  }
}
