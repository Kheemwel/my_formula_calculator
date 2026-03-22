import 'package:my_formula_calculator/features/formula/data/models/formula_model.dart';
import 'package:my_formula_calculator/features/formula/data/models/calculation_model.dart';
import 'package:my_formula_calculator/objectbox.g.dart';

/// Local ObjectBox data source for all formula and calculation CRUD operations.
class FormulaLocalDataSource {
  final Store _store;

  FormulaLocalDataSource(this._store);

  // ── Formula CRUD ──────────────────────────────────────────────────────────

  List<FormulaModel> getFormulas() {
    final box = _store.box<FormulaModel>();
    return box
        .query()
        .order(FormulaModel_.lastModified, flags: Order.descending)
        .build()
        .find();
  }

  Stream<List<FormulaModel>> watchFormulas() {
    final box = _store.box<FormulaModel>();
    return box
        .query()
        .order(FormulaModel_.lastModified, flags: Order.descending)
        .watch(triggerImmediately: true)
        .map((query) => query.find());
  }

  /// Puts (insert or update) a formula. Uses the `id` (uuid) to find an
  /// existing record and keep its ObjectBox int id, or inserts if new.
  void putFormula(FormulaModel model) {
    final box = _store.box<FormulaModel>();
    final existing = box
        .query(FormulaModel_.id.equals(model.id))
        .build()
        .findFirst();

    if (existing != null) {
      model.obxId = existing.obxId;
    }

    box.put(model);
  }

  /// Deletes a formula by its string `id` (uuid). Returns true if deleted.
  bool deleteFormula(String id) {
    final box = _store.box<FormulaModel>();
    final existing =
        box.query(FormulaModel_.id.equals(id)).build().findFirst();
    if (existing == null) return false;
    return box.remove(existing.obxId);
  }

  /// Updates only the `isFavorite` and `lastModified` fields of a formula.
  void toggleFavorite(String id, bool isFavorite) {
    final box = _store.box<FormulaModel>();
    final existing =
        box.query(FormulaModel_.id.equals(id)).build().findFirst();
    if (existing == null) return;

    existing.isFavorite = isFavorite;
    existing.lastModified = DateTime.now().toUtc();
    box.put(existing);
  }

  // ── Calculation History CRUD ───────────────────────────────────────────────

  List<CalculationModel> getCalculationHistory({int limit = 50}) {
    final box = _store.box<CalculationModel>();
    return box
        .query()
        .order(CalculationModel_.timestamp, flags: Order.descending)
        .build()
        .find()
        .take(limit)
        .toList();
  }

  Stream<List<CalculationModel>> watchCalculationHistory({int limit = 50}) {
    final box = _store.box<CalculationModel>();
    return box
        .query()
        .order(CalculationModel_.timestamp, flags: Order.descending)
        .watch(triggerImmediately: true)
        .map((query) => query.find().take(limit).toList());
  }

  void putCalculation(CalculationModel model) {
    final box = _store.box<CalculationModel>();
    box.put(model);
  }

  bool deleteCalculation(String id) {
    final box = _store.box<CalculationModel>();
    final existing =
        box.query(CalculationModel_.id.equals(id)).build().findFirst();
    if (existing == null) return false;
    return box.remove(existing.obxId);
  }

  void clearCalculationHistory() {
    _store.box<CalculationModel>().removeAll();
  }

  void deleteAllData() {
    _store.box<FormulaModel>().removeAll();
    _store.box<CalculationModel>().removeAll();
  }
}
