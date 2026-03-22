import 'package:dartz/dartz.dart';
import 'package:my_formula_calculator/core/errors/failures.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/calculation.dart';

abstract class FormulaRepository {
  Future<Either<Failure, List<Formula>>> getFormulas();
  Stream<Either<Failure, List<Formula>>> watchFormulas();
  Future<Either<Failure, void>> saveFormula(Formula formula);
  Future<Either<Failure, void>> deleteFormula(String formulaId);
  Future<Either<Failure, void>> toggleFavorite(String formulaId, bool isFavorite);
  
  // History methods
  Future<Either<Failure, List<Calculation>>> getCalculationHistory();
  Stream<Either<Failure, List<Calculation>>> watchCalculationHistory();
  Future<Either<Failure, void>> saveCalculation(Calculation calculation);
  Future<Either<Failure, void>> deleteCalculation(String calculationId);
  Future<Either<Failure, void>> clearCalculationHistory();
  Future<Either<Failure, void>> deleteAllUserData();
}
