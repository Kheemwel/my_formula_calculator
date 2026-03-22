import 'package:flutter/material.dart';
import 'package:my_formula_calculator/core/constants/app_spacing.dart';

class MathKeyboard extends StatelessWidget {
  final List<String> variables;
  final Function(String) onTokenTap;
  final VoidCallback onBackspace;
  final VoidCallback onClear;
  final VoidCallback onDone;

  static const double _gridHeight = 280.0;
  static const double _buttonFontSize = 16.0;
  static const double _controlIconSize = 20.0;
  static const double _numberAspectRatio = 2.2;
  static const double _operatorAspectRatio = 1.5;
  static const double _functionAspectRatio = 2.2;

  static const List<String> _numbers = [
    '7', '8', '9',
    '4', '5', '6',
    '1', '2', '3',
    '0', '.', ',',
    'PI', 'e',
  ];

  static const List<String> _operators = [
    '+', '-', '*', '/', '^',
    '(', ')', '%', '!', '=',
    '>', '<', '>=', '<=',
    '==', '!=', '&&', '||',
  ];

  static const List<String> _functions = [
    'SIN', 'COS', 'TAN',
    'ASIN', 'ACOS', 'ATAN',
    'ACOT', 'ATAN2', 'RAD',
    'DEG', 'ABS', 'SQRT',
    'LOG', 'LOG10', 'ROUND',
    'FLOOR', 'CEILING', 'RANDOM',
    'MAX', 'MIN', 'AVERAGE',
    'SUM', 'COALESCE', 'NOT',
    'IF', 'AND', 'OR',
  ];

  const MathKeyboard({
    super.key,
    required this.variables,
    required this.onTokenTap,
    required this.onBackspace,
    required this.onClear,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return DefaultTabController(
      length: 4,
      child: Container(
        color: colorScheme.surface,
        padding: EdgeInsets.fromLTRB(
          AppSpacing.m,
          AppSpacing.m,
          AppSpacing.m,
          MediaQuery.of(context).padding.bottom + AppSpacing.m,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TabBar(
              isScrollable: true,
              labelColor: colorScheme.primary,
              unselectedLabelColor: colorScheme.onSurfaceVariant,
              indicatorColor: colorScheme.primary,
              tabAlignment: TabAlignment.start,
              tabs: const [
                Tab(text: 'Variables'),
                Tab(text: 'Numbers'),
                Tab(text: 'Operators'),
                Tab(text: 'Functions'),
              ],
            ),
            const SizedBox(height: AppSpacing.m),
            SizedBox(
              height: _gridHeight,
              child: TabBarView(
                children: [
                  _buildVariablesTab(context),
                  _buildGridTab(context, _numbers, _numberAspectRatio, 3),
                  _buildGridTab(context, _operators, _operatorAspectRatio, 4),
                  _buildGridTab(context, _functions, _functionAspectRatio, 3, isFunc: true),
                ],
              ),
            ),
            const Divider(height: AppSpacing.l),
            _buildActionRow(context, colorScheme),
          ],
        ),
      ),
    );
  }

  Widget _buildVariablesTab(BuildContext context) {
    if (variables.isEmpty) {
      return Center(
        child: Text(
          'No variables available',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      );
    }
    return _buildGridTab(context, variables, 2.0, 3);
  }

  Widget _buildGridTab(
    BuildContext context,
    List<String> items,
    double aspectRatio,
    int crossAxisCount, {
    bool isFunc = false,
  }) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: AppSpacing.s,
        crossAxisSpacing: AppSpacing.s,
        childAspectRatio: aspectRatio,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final label = isFunc ? '$item()' : item;
        return _button(context, label, isFunc: isFunc);
      },
    );
  }

  Widget _buildActionRow(BuildContext context, ColorScheme colorScheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _controlButton(
          context,
          Icons.delete_sweep_outlined,
          onClear,
          color: colorScheme.errorContainer,
          iconColor: colorScheme.onErrorContainer,
          label: 'Clear',
        ),
        Row(
          children: [
            _controlButton(
              context,
              Icons.backspace_outlined,
              onBackspace,
              label: 'Delete',
            ),
            const SizedBox(width: AppSpacing.s),
            _controlButton(
              context,
              Icons.check,
              onDone,
              isPrimary: true,
              label: 'Done',
            ),
          ],
        ),
      ],
    );
  }

  Widget _button(BuildContext context, String text, {bool isFunc = false}) {
    final colorScheme = Theme.of(context).colorScheme;
    return FilledButton.tonal(
      style: FilledButton.styleFrom(
        padding: EdgeInsets.zero,
        backgroundColor: isFunc
            ? colorScheme.tertiaryContainer
            : colorScheme.surfaceContainerHighest,
        foregroundColor: isFunc
            ? colorScheme.onTertiaryContainer
            : colorScheme.onSurfaceVariant,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.borderRadiusM),
        ),
      ),
      onPressed: () => onTokenTap(text),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: _buttonFontSize,
        ),
      ),
    );
  }

  Widget _controlButton(
    BuildContext context,
    IconData icon,
    VoidCallback onTap, {
    bool isPrimary = false,
    Color? color,
    Color? iconColor,
    String? label,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
        backgroundColor: isPrimary
            ? colorScheme.primary
            : (color ?? colorScheme.surfaceContainerHighest),
        foregroundColor: isPrimary
            ? colorScheme.onPrimary
            : (iconColor ?? colorScheme.onSurfaceVariant),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.borderRadiusM),
        ),
      ),
      onPressed: onTap,
      icon: Icon(icon, size: _controlIconSize),
      label: Text(
        label ?? '',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
