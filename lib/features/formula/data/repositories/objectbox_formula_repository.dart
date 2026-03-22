import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:my_formula_calculator/core/errors/failures.dart';
import 'package:my_formula_calculator/features/formula/data/data_sources/formula_local_data_source.dart';
import 'package:my_formula_calculator/features/formula/data/models/calculation_model.dart';
import 'package:my_formula_calculator/features/formula/data/models/formula_model.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/calculation.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';

@LazySingleton(as: FormulaRepository)
class ObjectBoxFormulaRepository implements FormulaRepository {
  final FormulaLocalDataSource _dataSource;

  ObjectBoxFormulaRepository(this._dataSource);

  // ── Formulas ──────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, List<Formula>>> getFormulas() async {
    try {
      final models = _dataSource.getFormulas();
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<Formula>>> watchFormulas() {
    return _dataSource.watchFormulas().map(
          (models) => Right<Failure, List<Formula>>(
            models.map((m) => m.toEntity()).toList(),
          ),
        );
  }

  @override
  Future<Either<Failure, void>> saveFormula(Formula formula) async {
    try {
      _dataSource.putFormula(FormulaModel.fromEntity(formula));
      return const Right(null);
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteFormula(String formulaId) async {
    try {
      _dataSource.deleteFormula(formulaId);
      return const Right(null);
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> toggleFavorite(
    String formulaId,
    bool isFavorite,
  ) async {
    try {
      _dataSource.toggleFavorite(formulaId, isFavorite);
      return const Right(null);
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  // ── Calculation History ───────────────────────────────────────────────────

  @override
  Future<Either<Failure, List<Calculation>>> getCalculationHistory() async {
    try {
      final models = _dataSource.getCalculationHistory();
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<Calculation>>> watchCalculationHistory() {
    return _dataSource.watchCalculationHistory().map(
          (models) => Right<Failure, List<Calculation>>(
            models.map((m) => m.toEntity()).toList(),
          ),
        );
  }

  @override
  Future<Either<Failure, void>> saveCalculation(Calculation calculation) async {
    try {
      _dataSource.putCalculation(CalculationModel.fromEntity(calculation));
      return const Right(null);
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteCalculation(
    String calculationId,
  ) async {
    try {
      _dataSource.deleteCalculation(calculationId);
      return const Right(null);
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> clearCalculationHistory() async {
    try {
      _dataSource.clearCalculationHistory();
      return const Right(null);
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAllUserData() async {
    try {
      _dataSource.deleteAllData();
      return const Right(null);
    } catch (e) {
      return Left(Failure.cache(message: e.toString()));
    }
  }
}
