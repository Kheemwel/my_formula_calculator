class AppConstants {
  /// The duration to wait before processing search query changes.
  static const Duration searchDebounceDuration = Duration(milliseconds: 500);

  /// App Info
  static const String appVersion = '1.0.0';

  /// Regex Patterns
  static final RegExp variableNameRegex = RegExp(r'[a-zA-Z0-9_]');

  /// History
  static const int historyLimit = 50;

  // Private constructor to prevent instantiation
  AppConstants._();
}
