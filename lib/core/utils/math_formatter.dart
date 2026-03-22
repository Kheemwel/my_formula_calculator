class MathFormatter {
  static String formatResult(double value, String expression) {
    if (value.isInfinite || value.isNaN) {
      return 'Error';
    }

    // Heuristic for logical expression: check for comparison operators or logical functions
    final isLogical = expression.contains(RegExp(r'[<>=!&|]')) ||
        expression.toUpperCase().contains(RegExp(r'IF\(|NOT\(|COALESCE\(|AND\(|OR\('));

    if (isLogical && (value == 1.0 || value == 0.0)) {
      return value == 1.0 ? 'TRUE' : 'FALSE';
    }

    if (value % 1 == 0) {
      return value.toInt().toString();
    }

    return value.toStringAsFixed(2);
  }

  MathFormatter._();
}
