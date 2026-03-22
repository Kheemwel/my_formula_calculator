class AppStrings {
  // App
  static const String appName = 'My Formula Calculator';
  static const String genericError = 'Something went wrong';
  static const String error = 'Error';
  static const String errorPrefix = 'Error: ';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String add = 'Add';

  // Home Screen
  static const String homeTitle = 'My Formulas';
  static const String searchHint = 'Search formulas...';
  static const String sortDateCreated = 'Date Created';
  static const String sortAlphabetical = 'Alphabetical';
  static const String sortLastModified = 'Last Modified';
  static const String favoritesHeader = 'Favorites';
  static const String otherFormulasHeader = 'Other Formulas';
  static const String allFormulasHeader = 'All Formulas';
  static const String noFormulasFound = 'No formulas match your search';
  static const String noFormulasYet = 'No formulas yet';
  static const String createFirstFormula = 'Tap the + button to create your first one!';
  static const String tapToCalculate = 'Tap to calculate';

  // Formula Editor
  static const String newFormula = 'New Formula';
  static const String editFormula = 'Edit Formula';
  static const String formulaTitle = 'Formula Title';
  static const String formulaTitleHint = 'e.g. Area of Triangle';
  static const String formulaDescription = 'Description (Optional)';
  static const String formulaDescriptionHint = 'e.g. Calculates the area of a triangle given base and height';
  static const String inputParameters = 'Input Parameters';
  static const String constants = 'Constants';
  static const String outputParameters = 'Output Parameters';
  static const String varNameLabel = 'Variable Name';
  static const String varNameHint = 'Variable Name (no spaces)';
  static const String displayNameLabel = 'Display Name';
  static const String defaultValueLabel = 'Default Value';
  static const String unitLabel = 'Unit';
  static const String valueLabel = 'Value';
  static const String outputNameLabel = 'Output Name';
  static const String expressionHint = 'Expression (e.g. x + y)';
  static const String noItemsAddedYet = 'No {type}s added yet.';
  static const String previewTooltip = 'Preview';
  
  // Validation Errors
  static const String errorTitleEmpty = 'Title cannot be empty';
  static const String errorNoInputs = 'Add at least one input parameter';
  static const String errorNoOutputs = 'Add at least one output parameter';
  static const String errorExpressionEmpty = 'Expression cannot be empty';
  static const String errorInvalidExpression = 'Invalid expression';

  // Formula Calculator
  static const String inputs = 'Inputs';
  static const String results = 'Results';
  static const String constantsUsed = 'Constants Used';
  static const String usingVariable = 'Using variable: ';
  static const String savingToHistory = 'Saving to history...';
  static const String previewBadge = 'PREVIEW';
  static const String saveOnExitTooltip = 'Calculation session will be saved to history upon exit';
  static const String saveOnExit = 'Save on Exit';

  // History Screen
  static const String historyTitle = 'Calculation History';
  static const String clearHistory = 'Clear History';
  static const String clearHistoryConfirmMessage = 'Are you sure you want to delete all calculation history? This action cannot be undone.';
  static const String deleteAll = 'Delete All';
  static const String noHistoryYet = 'No history yet';

  // Settings Screen
  static const String settings = 'Settings';
  static const String preferences = 'Preferences';
  static const String themeMode = 'Theme Mode';
  static const String about = 'About';
  static const String version = 'Version';
  static const String selectThemeMode = 'Select Theme Mode';
  static const String themeSystem = 'System (Always use system settings)';
  static const String themeLight = 'Light';
  static const String themeDark = 'Dark';
  static const String themeSystemShort = 'System';

  // Data Management
  static const String dataManagement = 'Data Management';
  static const String importFormulas = 'Import Formulas';
  static const String exportFormulas = 'Export Formulas';
  static const String importExportSub = 'Backup and restore your custom formulas';
  static const String importingFormulas = 'Importing formulas...';
  static const String exportingFormulas = 'Exporting formulas...';
  static const String exportSuccess = 'Formulas exported successfully';
  static const String importSuccess = 'Formulas imported successfully';
  static const String importError = 'Failed to import formulas';
  static const String exportError = 'Failed to export formulas';

  // User Guide
  static const String userGuideTitle = 'User Guide';
  static const String guideCreateTitle = 'Creating a Formula';
  static const String guideCreateContent = 'Tap the "+" button on the home screen to create a new formula. You can define parameters and write the mathematical expression using them.';
  static const String guideParamTitle = 'Using Parameters';
  static const String guideParamContent = 'Define input variables (like "width" or "height") for your formula. When calculating, you will be prompted to enter values for these parameters.';
  static const String guideCalcTitle = 'Calculating';
  static const String guideCalcContent = 'Tap on a formula from the home screen to open the calculator. Enter the parameters required to get the result automatically.';
  static const String guideHistoryTitle = 'History';
  static const String guideHistoryContent = 'View your previous calculations by tapping the history icon in the app bar. Calculations are saved automatically when you use a formula.';

  static const String formulasImported = 'formulas imported';
  static const String exportingFormulasTitle = 'Exporting formulas...';
  static const String noFormulasFoundToExport = 'No formulas found to export.';
  static const String exportFailed = 'Export failed: ';
  static const String selectBackupDestination = 'Select destination for backup';
  static const String backupFilenamePrefix = 'formulas_backup_';
  static const String failedToReadFileData = 'Failed to read file data.';
  static const String noFormulasInFile = 'No formulas found in the selected file.';
  static const String importingProgressPrefix = 'Importing ';
  static const String importingProgressOf = ' of ';
  static const String successfullyImported = 'Successfully imported ';
  static const String deleteFormulaTitle = 'Delete Formula?';
  static const String deleteFormulaConfirmPrefix = 'Are you sure you want to delete "';
  static const String deleteFormulaConfirmSuffix = '"?';
  static const String edit = 'Edit';
  static const String justNow = 'Just now';
  static const String yesterday = 'Yesterday';
  static const String minsAgo = 'm ago';
  static const String hoursAgo = 'h ago';
  static const String daysAgo = 'd ago';
  static const String createdPrefix = 'Created:';
  static const String modifiedPrefix = 'Modified:';

  AppStrings._();
}
