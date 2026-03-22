// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/formula/data/data_sources/formula_local_data_source.dart'
    as _i188;
import '../../features/formula/data/repositories/objectbox_formula_repository.dart'
    as _i695;
import '../../features/formula/domain/repositories/formula_repository.dart'
    as _i440;
import '../../features/formula_calculator/presentation/bloc/formula_calculator_bloc.dart'
    as _i238;
import '../../features/formula_editor/presentation/bloc/formula_editor_bloc.dart'
    as _i433;
import '../../features/history/presentation/bloc/history_bloc.dart' as _i1070;
import '../../features/home/presentation/bloc/home_bloc.dart' as _i202;
import '../../features/settings/data/repositories/preferences_settings_repository.dart'
    as _i776;
import '../../features/settings/domain/repositories/settings_repository.dart'
    as _i674;
import '../../features/settings/presentation/bloc/data_management/data_management_bloc.dart'
    as _i795;
import '../../features/settings/presentation/bloc/settings_bloc.dart' as _i585;
import '../../objectbox.g.dart' as _i424;
import '../database/objectbox_store.dart' as _i561;
import '../math/formula_evaluator.dart' as _i350;
import 'core_module.dart' as _i154;
import 'local_module.dart' as _i519;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    final localModule = _$LocalModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => coreModule.sharedPreferences,
      preResolve: true,
    );
    await gh.singletonAsync<_i561.ObjectBoxStore>(
      () => localModule.objectBoxStore,
      preResolve: true,
    );
    gh.lazySingleton<_i350.FormulaEvaluator>(() => _i350.FormulaEvaluator());
    gh.lazySingleton<_i424.Store>(
      () => localModule.store(gh<_i561.ObjectBoxStore>()),
    );
    gh.lazySingleton<_i674.SettingsRepository>(
      () => _i776.PreferencesSettingsRepository(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i585.SettingsBloc>(
      () => _i585.SettingsBloc(gh<_i674.SettingsRepository>()),
    );
    gh.lazySingleton<_i188.FormulaLocalDataSource>(
      () => localModule.formulaLocalDataSource(gh<_i424.Store>()),
    );
    gh.lazySingleton<_i440.FormulaRepository>(
      () =>
          _i695.ObjectBoxFormulaRepository(gh<_i188.FormulaLocalDataSource>()),
    );
    gh.factory<_i795.DataManagementBloc>(
      () => _i795.DataManagementBloc(
        gh<_i440.FormulaRepository>(),
        gh<_i674.SettingsRepository>(),
      ),
    );
    gh.factory<_i1070.HistoryBloc>(
      () => _i1070.HistoryBloc(gh<_i440.FormulaRepository>()),
    );
    gh.factory<_i202.HomeBloc>(
      () => _i202.HomeBloc(gh<_i440.FormulaRepository>()),
    );
    gh.factory<_i238.FormulaCalculatorBloc>(
      () => _i238.FormulaCalculatorBloc(
        gh<_i350.FormulaEvaluator>(),
        gh<_i440.FormulaRepository>(),
      ),
    );
    gh.factory<_i433.FormulaEditorBloc>(
      () => _i433.FormulaEditorBloc(
        gh<_i440.FormulaRepository>(),
        gh<_i350.FormulaEvaluator>(),
      ),
    );
    return this;
  }
}

class _$CoreModule extends _i154.CoreModule {}

class _$LocalModule extends _i519.LocalModule {}
