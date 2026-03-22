import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_formula_calculator/core/di/injection.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula_calculator/presentation/bloc/formula_calculator_bloc.dart';
import 'package:my_formula_calculator/features/formula_calculator/presentation/bloc/formula_calculator_event.dart';
import 'package:my_formula_calculator/features/formula_calculator/presentation/bloc/formula_calculator_state.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';
import 'package:my_formula_calculator/core/constants/app_spacing.dart';
import 'package:my_formula_calculator/core/utils/math_formatter.dart';

class FormulaCalculatorScreen extends StatelessWidget {
  final Formula formula;
  final bool isPreview;

  const FormulaCalculatorScreen({
    super.key,
    required this.formula,
    this.isPreview = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<FormulaCalculatorBloc>()
        ..add(FormulaCalculatorEvent.started(formula, isPreview: isPreview)),
      child: const FormulaCalculatorView(),
    );
  }
}

class FormulaCalculatorView extends StatelessWidget {
  const FormulaCalculatorView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<FormulaCalculatorBloc, FormulaCalculatorState>(
      listenWhen: (previous, current) =>
          !previous.saveCompleted && current.saveCompleted,
      listener: (context, state) {
        if (state.saveCompleted) {
          context.pop();
        }
      },
      child: BlocBuilder<FormulaCalculatorBloc, FormulaCalculatorState>(
        builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Text(state.formula.emoji),
                AppSpacing.wS,
                Expanded(child: Text(state.formula.title)),
              ],
            ),
            actions: [
              if (state.isPreview)
                _buildPreviewBadge(context)
              else if (state.results.isNotEmpty && state.errorMessage == null)
                _buildAutoSaveIndicator(context),
            ],
          ),
          body: PopScope(
            canPop: state.saveCompleted,
            onPopInvokedWithResult: (didPop, result) {
              if (didPop) return;

              // Trigger save if not already saving or completed
              if (!state.isSaving && !state.saveCompleted) {
                context.read<FormulaCalculatorBloc>().add(
                  const FormulaCalculatorEvent.recordRequested(),
                );
              }
            },
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: AppSpacing.edgeInsetsL,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (state.formula.description.isNotEmpty) ...[
                        Text(
                          state.formula.description,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        AppSpacing.hXXL,
                      ],

                      Text(
                        AppStrings.inputs,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      AppSpacing.hL,
                      ...state.formula.inputs.map(
                        (input) => _buildInputField(context, input),
                      ),

                      if (state.formula.constants.isNotEmpty) ...[
                        const SizedBox(height: 24),
                        _buildConstantsSection(
                          context,
                          state.formula.constants,
                        ),
                      ],

                      AppSpacing.hXXXL,
                      Text(
                        AppStrings.results,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      AppSpacing.hL,
                      ...state.formula.outputs.map(
                        (output) => _buildResultCard(
                          context,
                          output,
                          state.results[output.name],
                        ),
                      ),

                      if (state.errorMessage != null) ...[
                        const SizedBox(height: 16),
                        Text(
                          state.errorMessage!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ],
                    ],
                  ),
                ),
                if (state.isSaving)
                  Container(
                    color: Colors.black.withValues(alpha: 0.3),
                    child: const Center(
                      child: Card(
                        child: Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 40,
                                height: 40,
                                child: CircularProgressIndicator(strokeWidth: 3),
                              ),
                              SizedBox(height: 16),
                              Text(AppStrings.savingToHistory),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

  Widget _buildPreviewBadge(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.amber.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.visibility_outlined, size: 14, color: Colors.amber),
          const SizedBox(width: 4),
          Text(
            AppStrings.previewBadge,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Colors.amber[900],
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAutoSaveIndicator(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Tooltip(
        message: AppStrings.saveOnExitTooltip,
        child: Row(
          children: [
            Icon(
              Icons.history_rounded,
              size: 16,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 4),
            Text(
              AppStrings.saveOnExit,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(BuildContext context, InputParameter input) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.l),
      child: TextFormField(
        initialValue: input.defaultValue.toString(),
        decoration: InputDecoration(
          labelText: input.displayName.isEmpty
              ? input.variableName
              : '${input.displayName} (${input.variableName})',
          suffixText: input.unit,
          border: const OutlineInputBorder(),
        ),
        keyboardType: TextInputType.number,
        onChanged: (v) {
          final value = double.tryParse(v) ?? 0.0;
          context.read<FormulaCalculatorBloc>().add(
            FormulaCalculatorEvent.inputValueChanged(input.variableName, value),
          );
        },
      ),
    );
  }

  Widget _buildConstantsSection(
    BuildContext context,
    List<ConstantParameter> constants,
  ) {
    return ExpansionTile(
      title: const Text(AppStrings.constantsUsed),
      leading: const Icon(Icons.info_outline),
      children: constants
          .map(
            (c) => ListTile(
              title: Text(c.displayName),
              subtitle: Text('${c.variableName} = ${c.value} ${c.unit}'),
              dense: true,
            ),
          )
          .toList(),
    );
  }

  Widget _buildResultCard(
    BuildContext context,
    OutputParameter output,
    double? value,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final displayValue = value != null 
        ? MathFormatter.formatResult(value, output.expression) 
        : '---';

    return Card(
      color: colorScheme.primaryContainer,
      margin: const EdgeInsets.only(bottom: AppSpacing.l),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    output.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    output.expression,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onPrimaryContainer.withValues(alpha: 0.58),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  displayValue,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                if (output.unit.isNotEmpty) ...[
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    output.unit,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
