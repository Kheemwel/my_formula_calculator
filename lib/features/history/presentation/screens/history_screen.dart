import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:my_formula_calculator/core/constants/app_spacing.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/calculation.dart';
import 'package:my_formula_calculator/features/history/presentation/bloc/history_bloc.dart';
import 'package:my_formula_calculator/core/utils/math_formatter.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.historyTitle),
          actions: [
            BlocBuilder<HistoryBloc, HistoryState>(
              builder: (context, state) {
                final hasHistory = state.maybeWhen(
                  success: (history) => history.isNotEmpty,
                  orElse: () => false,
                );

                if (!hasHistory) {
                  return IconButton(
                    icon: const Icon(Icons.refresh),
                    onPressed: () {
                      context.read<HistoryBloc>().add(const HistoryEvent.refreshRequested());
                    },
                  );
                }

                return Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.delete_sweep_outlined),
                      tooltip: AppStrings.clearHistory,
                      onPressed: () async {
                        final delete = await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text(AppStrings.clearHistory),
                            content: const Text(AppStrings.clearHistoryConfirmMessage),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(context).pop(false),
                                child: const Text(AppStrings.cancel),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.of(context).pop(true),
                                style: FilledButton.styleFrom(
                                  backgroundColor: Theme.of(context).colorScheme.error,
                                  foregroundColor: Theme.of(context).colorScheme.onError,
                                ),
                                child: const Text(AppStrings.deleteAll),
                              ),
                            ],
                          ),
                        );

                        if (delete == true && context.mounted) {
                          context.read<HistoryBloc>().add(const HistoryEvent.clearHistoryRequested());
                        }
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.refresh),
                      onPressed: () {
                        context.read<HistoryBloc>().add(const HistoryEvent.refreshRequested());
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<HistoryBloc, HistoryState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => const Center(child: CircularProgressIndicator()),
              failure: (message) => Center(child: Text('${AppStrings.errorPrefix}$message')),
              success: (history) {
                if (history.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.history_rounded,
                          size: 64,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        AppSpacing.hM,
                        Text(
                          AppStrings.noHistoryYet,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                        ),
                      ],
                    ),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(AppSpacing.m),
                  itemCount: history.length,
                  itemBuilder: (context, index) {
                    final calc = history[index];
                    return _CalculationCard(calculation: calc);
                  },
                );
              },
            );
          },
        ),
    );
  }
}

class _CalculationCard extends StatelessWidget {
  final Calculation calculation;

  const _CalculationCard({required this.calculation});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final dateStr = DateFormat('MMM d, yyyy • HH:mm').format(calculation.timestamp);

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.m),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        calculation.formulaTitle,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        dateStr,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20),
                  onPressed: () {
                    context.read<HistoryBloc>().add(HistoryEvent.deleteRequested(calculation.id));
                  },
                ),
              ],
            ),
            const Divider(),
            Text(
              AppStrings.inputs,
              style: theme.textTheme.labelSmall?.copyWith(
                color: colorScheme.outline,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            ...calculation.inputs.map((input) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(input.name, style: theme.textTheme.bodySmall),
                      Text(
                        '${input.value % 1 == 0 ? input.value.toInt() : input.value.toStringAsFixed(2)} ${input.unit}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                )),
            const Divider(),
            Text(
              AppStrings.results,
              style: theme.textTheme.labelSmall?.copyWith(
                color: colorScheme.outline,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            ...calculation.results.map((res) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(res.name, style: theme.textTheme.bodyMedium),
                      Text(
                        '${MathFormatter.formatResult(res.value, res.expression)} ${res.unit}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
