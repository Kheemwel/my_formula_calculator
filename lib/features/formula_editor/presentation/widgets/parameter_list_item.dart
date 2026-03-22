import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_formula_calculator/core/constants/app_constants.dart';
import 'package:my_formula_calculator/core/constants/app_spacing.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';
import 'package:my_formula_calculator/core/di/injection.dart';
import 'package:my_formula_calculator/core/math/formula_evaluator.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/bloc/formula_editor_event.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/widgets/math_keyboard.dart';

class ParameterListItem extends StatefulWidget {
  final int index;
  final dynamic parameter;
  final ParameterType type;
  final List<String> availableVariables;
  final VoidCallback onRemove;
  final Function(dynamic) onChanged;
  final bool showErrors;

  const ParameterListItem({
    super.key,
    required this.index,
    required this.parameter,
    required this.type,
    required this.availableVariables,
    required this.onRemove,
    required this.onChanged,
    this.showErrors = false,
  });

  @override
  State<ParameterListItem> createState() => _ParameterListItemState();
}

class _ParameterListItemState extends State<ParameterListItem> {
  late Map<String, TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _initControllers();
  }

  void _initControllers() {
    _controllers = {};
    if (widget.type == ParameterType.input) {
      final p = widget.parameter as InputParameter;
      _controllers['variableName'] = TextEditingController(
        text: p.variableName,
      );
      _controllers['displayName'] = TextEditingController(text: p.displayName);
      _controllers['defaultValue'] = TextEditingController(
        text: p.defaultValue.toString(),
      );
      _controllers['unit'] = TextEditingController(text: p.unit);
    } else if (widget.type == ParameterType.constant) {
      final p = widget.parameter as ConstantParameter;
      _controllers['variableName'] = TextEditingController(
        text: p.variableName,
      );
      _controllers['displayName'] = TextEditingController(text: p.displayName);
      _controllers['value'] = TextEditingController(text: p.value.toString());
      _controllers['unit'] = TextEditingController(text: p.unit);
    } else if (widget.type == ParameterType.output) {
      final p = widget.parameter as OutputParameter;
      _controllers['name'] = TextEditingController(text: p.name);
      _controllers['expression'] = TextEditingController(text: p.expression);
      _controllers['unit'] = TextEditingController(text: p.unit);
    }
  }

  @override
  void didUpdateWidget(ParameterListItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Sync controllers if parameters changed from outside (e.g. from BLoC)
    if (widget.parameter != oldWidget.parameter) {
      _syncControllers();
    }
  }

  void _syncControllers() {
    if (widget.type == ParameterType.input) {
      final p = widget.parameter as InputParameter;
      _updateIfChanged(_controllers['variableName']!, p.variableName);
      _updateIfChanged(_controllers['displayName']!, p.displayName);
      _updateIfChanged(
        _controllers['defaultValue']!,
        p.defaultValue.toString(),
      );
      _updateIfChanged(_controllers['unit']!, p.unit);
    } else if (widget.type == ParameterType.constant) {
      final p = widget.parameter as ConstantParameter;
      _updateIfChanged(_controllers['variableName']!, p.variableName);
      _updateIfChanged(_controllers['displayName']!, p.displayName);
      _updateIfChanged(_controllers['value']!, p.value.toString());
      _updateIfChanged(_controllers['unit']!, p.unit);
    } else if (widget.type == ParameterType.output) {
      final p = widget.parameter as OutputParameter;
      _updateIfChanged(_controllers['name']!, p.name);
      _updateIfChanged(_controllers['expression']!, p.expression);
      _updateIfChanged(_controllers['unit']!, p.unit);
    }
  }

  void _updateIfChanged(TextEditingController controller, String text) {
    if (controller.text != text) {
      // Preserve cursor position if possible
      final offset = controller.selection.baseOffset;
      controller.text = text;
      if (offset >= 0 && offset <= text.length) {
        controller.selection = TextSelection.collapsed(offset: offset);
      }
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        vertical: AppSpacing.xs,
        horizontal: AppSpacing.s,
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Left side: Editing fields
            Expanded(
              child: Padding(
                padding: AppSpacing.edgeInsetsM,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const SizedBox(width: AppSpacing.s),
                        Expanded(
                          child: Text(
                            _getLabelForType(),
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                            size: 20,
                          ),
                          onPressed: widget.onRemove,
                          tooltip: 'Remove',
                        ),
                      ],
                    ),
                    const Divider(),
                    if (widget.type == ParameterType.input) ...[
                      _buildTextField(
                        label: AppStrings.varNameLabel,
                        hint: AppStrings.varNameHint,
                        controller: _controllers['variableName']!,
                        onChanged: (v) => widget.onChanged(
                          (widget.parameter as InputParameter).copyWith(
                            variableName: v,
                          ),
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            AppConstants.variableNameRegex,
                          ),
                        ],
                      ),
                      _buildTextField(
                        label: '${AppStrings.displayNameLabel} (Optional)',
                        hint: 'e.g. Radius of Circle',
                        controller: _controllers['displayName']!,
                        onChanged: (v) => widget.onChanged(
                          (widget.parameter as InputParameter).copyWith(
                            displayName: v,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              label: AppStrings.defaultValueLabel,
                              controller: _controllers['defaultValue']!,
                              keyboardType: TextInputType.number,
                              onChanged: (v) => widget.onChanged(
                                (widget.parameter as InputParameter).copyWith(
                                  defaultValue: double.tryParse(v) ?? 0.0,
                                ),
                              ),
                            ),
                          ),
                          AppSpacing.wS,
                          Expanded(
                            child: _buildTextField(
                              label: '${AppStrings.unitLabel} (Optional)',
                              hint: 'e.g. cm',
                              controller: _controllers['unit']!,
                              onChanged: (v) => widget.onChanged(
                                (widget.parameter as InputParameter).copyWith(
                                  unit: v,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ] else if (widget.type == ParameterType.constant) ...[
                      _buildTextField(
                        label: AppStrings.varNameLabel,
                        hint: 'e.g. pi',
                        controller: _controllers['variableName']!,
                        onChanged: (v) => widget.onChanged(
                          (widget.parameter as ConstantParameter).copyWith(
                            variableName: v,
                          ),
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            AppConstants.variableNameRegex,
                          ),
                        ],
                      ),
                      _buildTextField(
                        label: '${AppStrings.displayNameLabel} (Optional)',
                        hint: 'e.g. Pi Constant',
                        controller: _controllers['displayName']!,
                        onChanged: (v) => widget.onChanged(
                          (widget.parameter as ConstantParameter).copyWith(
                            displayName: v,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              label: AppStrings.valueLabel,
                              controller: _controllers['value']!,
                              keyboardType: TextInputType.number,
                              onChanged: (v) => widget.onChanged(
                                (widget.parameter as ConstantParameter)
                                    .copyWith(value: double.tryParse(v) ?? 0.0),
                              ),
                            ),
                          ),
                          AppSpacing.wS,
                          Expanded(
                            child: _buildTextField(
                              label: '${AppStrings.unitLabel} (Optional)',
                              hint: 'e.g. units',
                              controller: _controllers['unit']!,
                              onChanged: (v) => widget.onChanged(
                                (widget.parameter as ConstantParameter)
                                    .copyWith(unit: v),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ] else if (widget.type == ParameterType.output) ...[
                      _buildTextField(
                        label: AppStrings.outputNameLabel,
                        hint: 'e.g. Area',
                        controller: _controllers['name']!,
                        onChanged: (v) => widget.onChanged(
                          (widget.parameter as OutputParameter).copyWith(
                            name: v,
                          ),
                        ),
                      ),
                      _buildTextField(
                        label: AppStrings.expressionHint,
                        controller: _controllers['expression']!,
                        onChanged: (v) => widget.onChanged(
                          (widget.parameter as OutputParameter).copyWith(
                            expression: v,
                          ),
                        ),
                        errorText: _getOutputExpressionError(),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.calculate),
                          onPressed: () => _showMathKeyboard(context),
                        ),
                      ),
                      _buildTextField(
                        label: '${AppStrings.unitLabel} (Optional)',
                        hint: 'e.g. sq cm',
                        controller: _controllers['unit']!,
                        onChanged: (v) => widget.onChanged(
                          (widget.parameter as OutputParameter).copyWith(
                            unit: v,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            // Right side: Drag handle
            const VerticalDivider(width: 1),
            ReorderableDragStartListener(
              index: widget.index,
              child: Container(
                width: 48,
                color: Colors.transparent,
                child: const Center(
                  child: Icon(Icons.drag_handle_rounded, color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  PersistentBottomSheetController? _mathKeyboardController;

  void _showMathKeyboard(BuildContext context) {
    _mathKeyboardController = Scaffold.of(context).showBottomSheet((
      bottomSheetContext,
    ) {
      return MathKeyboard(
        variables: widget.availableVariables,
        onTokenTap: (token) {
          final controller = _controllers['expression']!;
          final currentExpr = controller.text;
          final selection = controller.selection;

          String newExpr;
          int newOffset;

          if (selection.baseOffset >= 0) {
            newExpr = currentExpr.replaceRange(
              selection.start,
              selection.end,
              token,
            );
            newOffset = selection.start + token.length;
          } else {
            newExpr = currentExpr + token;
            newOffset = newExpr.length;
          }

          if (token.endsWith('()')) {
            newOffset -= 1;
          }

          controller.value = controller.value.copyWith(
            text: newExpr,
            selection: TextSelection.collapsed(offset: newOffset),
          );

          widget.onChanged(
            (widget.parameter as OutputParameter).copyWith(expression: newExpr),
          );
        },
        onBackspace: () {
          final controller = _controllers['expression']!;
          final currentExpr = controller.text;
          final selection = controller.selection;

          if (currentExpr.isEmpty) return;

          String newExpr;
          int newOffset;

          if (selection.baseOffset > 0) {
            if (selection.start != selection.end) {
              newExpr = currentExpr.replaceRange(
                selection.start,
                selection.end,
                '',
              );
              newOffset = selection.start;
            } else {
              newExpr = currentExpr.replaceRange(
                selection.start - 1,
                selection.start,
                '',
              );
              newOffset = selection.start - 1;
            }
          } else if (selection.baseOffset == 0) {
            return;
          } else {
            newExpr = currentExpr.substring(0, currentExpr.length - 1);
            newOffset = newExpr.length;
          }

          controller.value = controller.value.copyWith(
            text: newExpr,
            selection: TextSelection.collapsed(offset: newOffset),
          );

          widget.onChanged(
            (widget.parameter as OutputParameter).copyWith(expression: newExpr),
          );
        },
        onClear: () {
          final controller = _controllers['expression']!;
          controller.clear();
          widget.onChanged(
            (widget.parameter as OutputParameter).copyWith(expression: ''),
          );
        },
        onDone: () => _mathKeyboardController?.close(),
      );
    });
  }

  String? _getOutputExpressionError() {
    if (!widget.showErrors || widget.type != ParameterType.output) return null;
    final p = widget.parameter as OutputParameter;
    if (p.expression.isEmpty) return AppStrings.errorExpressionEmpty;
    final evaluator = getIt<FormulaEvaluator>();
    if (!evaluator.validate(p.expression, widget.availableVariables)) {
      return AppStrings.errorInvalidExpression;
    }
    return null;
  }

  String _getLabelForType() {
    final typeName = widget.type.name;
    final prefix = '${typeName[0].toUpperCase()}${typeName.substring(1)}';
    return '$prefix ${widget.index + 1}';
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required Function(String) onChanged,
    String? hint,
    String? errorText,
    TextInputType keyboardType = TextInputType.text,
    Widget? suffixIcon,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          errorText: errorText,
          suffixIcon: suffixIcon,
        ),
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
      ),
    );
  }
}
