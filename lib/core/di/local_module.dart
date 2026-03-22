import 'package:injectable/injectable.dart';
import 'package:my_formula_calculator/core/database/objectbox_store.dart';
import 'package:my_formula_calculator/features/formula/data/data_sources/formula_local_data_source.dart';
import 'package:my_formula_calculator/objectbox.g.dart';

@module
abstract class LocalModule {
  @preResolve
  @singleton
  Future<ObjectBoxStore> get objectBoxStore => ObjectBoxStore.create();

  @lazySingleton
  Store store(ObjectBoxStore wrapper) => wrapper.store;

  @lazySingleton
  FormulaLocalDataSource formulaLocalDataSource(Store store) =>
      FormulaLocalDataSource(store);
}
