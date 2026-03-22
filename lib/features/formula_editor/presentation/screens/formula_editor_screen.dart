import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_formula_calculator/core/di/injection.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/bloc/formula_editor_bloc.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/bloc/formula_editor_event.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/bloc/formula_editor_state.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/widgets/emoji_selector.dart';
import 'package:my_formula_calculator/features/formula_editor/presentation/widgets/parameter_list_item.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';
import 'package:my_formula_calculator/core/constants/app_spacing.dart';


class FormulaEditorScreen extends StatelessWidget {
  final Formula? initialFormula;

  const FormulaEditorScreen({super.key, this.initialFormula});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<FormulaEditorBloc>()
        ..add(FormulaEditorEvent.started(initialFormula)),
      child: const FormulaEditorView(),
    );
  }
}

class FormulaEditorView extends StatefulWidget {
  const FormulaEditorView({super.key});

  @override
  State<FormulaEditorView> createState() => _FormulaEditorViewState();
}

class _FormulaEditorViewState extends State<FormulaEditorView> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  bool _controllersInitialized = false;
  final Set<ParameterType> _expandedSections = {ParameterType.input, ParameterType.output}; // Default expanded

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FormulaEditorBloc, FormulaEditorState>(
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!), backgroundColor: Colors.red),
          );
        }
        if (state.saveSuccess) {
          context.pop();
        }
        if (!_controllersInitialized && !state.isSaving) {
          _titleController.text = state.formula.title;
          _descriptionController.text = state.formula.description;
          _controllersInitialized = true;
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text(state.isNew ? AppStrings.newFormula : AppStrings.editFormula),
            actions: [
              if (!state.isSaving)
                IconButton(
                  icon: const Icon(Icons.visibility_outlined),
                  tooltip: AppStrings.previewTooltip,
                  onPressed: () async {
                    await context.push(
                      '/calculator',
                      extra: {'formula': state.formula, 'isPreview': true},
                    );
                  },
                ),
              if (state.isSaving)
                const SizedBox(
                  width: 48,
                  height: 48,
                  child: Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                      ),
                    ),
                  ),
                )
              else
                IconButton(
                  icon: const Icon(Icons.check),
                  onPressed: () {
                    context.read<FormulaEditorBloc>().add(const FormulaEditorEvent.savePressed());
                  },
                ),
            ],
          ),
          body: SingleChildScrollView(
            padding: AppSpacing.edgeInsetsL,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EmojiSelector(
                      currentEmoji: state.formula.emoji,
                      onEmojiSelected: (emoji) {
                        context.read<FormulaEditorBloc>().add(FormulaEditorEvent.emojiChanged(emoji));
                      },
                    ),
                    AppSpacing.wL,
                    Expanded(
                      child: Column(
                        children: [
                          TextField(
                            controller: _titleController,
                            decoration: InputDecoration(
                              labelText: AppStrings.formulaTitle,
                              hintText: AppStrings.formulaTitleHint,
                              errorText: state.showFieldErrors && state.formula.title.isEmpty ? AppStrings.errorTitleEmpty : null,
                            ),
                            onChanged: (v) {
                              context.read<FormulaEditorBloc>().add(FormulaEditorEvent.titleChanged(v));
                            },
                          ),
                          AppSpacing.hS,
                          TextField(
                            controller: _descriptionController,
                            decoration: const InputDecoration(
                              labelText: AppStrings.formulaDescription,
                              hintText: AppStrings.formulaDescriptionHint,
                            ),
                            maxLines: 2,
                            onChanged: (v) {
                              context.read<FormulaEditorBloc>().add(FormulaEditorEvent.descriptionChanged(v));
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                AppSpacing.hXXL,
                
                _buildSectionHeader(
                  context,
                  title: AppStrings.inputParameters,
                  icon: Icons.input_outlined,
                  type: ParameterType.input,
                  isExpanded: _expandedSections.contains(ParameterType.input),
                  error: state.showFieldErrors && state.formula.inputs.isEmpty ? AppStrings.errorNoInputs : null,
                  onToggle: () => setState(() => _expandedSections.contains(ParameterType.input) 
                      ? _expandedSections.remove(ParameterType.input) 
                      : _expandedSections.add(ParameterType.input)),
                  onAdd: () => context.read<FormulaEditorBloc>().add(const FormulaEditorEvent.inputAdded()),
                ),
                if (_expandedSections.contains(ParameterType.input))
                  _buildParameterList(
                    items: state.formula.inputs,
                    type: ParameterType.input,
                    availableVariables: [], // Not needed for inputs
                    showErrors: state.showFieldErrors,
                    onReorder: (oldIdx, newIdx) => context.read<FormulaEditorBloc>().add(FormulaEditorEvent.reordered(oldIdx, newIdx, ParameterType.input)),
                    onRemove: (idx) => context.read<FormulaEditorBloc>().add(FormulaEditorEvent.inputRemoved(idx)),
                    onChanged: (idx, item) => context.read<FormulaEditorBloc>().add(FormulaEditorEvent.inputUpdated(idx, item)),
                  ),

                AppSpacing.hL,
                _buildSectionHeader(
                  context,
                  title: AppStrings.constants,
                  icon: Icons.numbers_outlined,
                  type: ParameterType.constant,
                  isExpanded: _expandedSections.contains(ParameterType.constant),
                  onToggle: () => setState(() => _expandedSections.contains(ParameterType.constant) 
                      ? _expandedSections.remove(ParameterType.constant) 
                      : _expandedSections.add(ParameterType.constant)),
                  onAdd: () => context.read<FormulaEditorBloc>().add(const FormulaEditorEvent.constantAdded()),
                ),
                if (_expandedSections.contains(ParameterType.constant))
                  _buildParameterList(
                    items: state.formula.constants,
                    type: ParameterType.constant,
                    availableVariables: [], // Not needed for constants
                    showErrors: state.showFieldErrors,
                    onReorder: (oldIdx, newIdx) => context.read<FormulaEditorBloc>().add(FormulaEditorEvent.reordered(oldIdx, newIdx, ParameterType.constant)),
                    onRemove: (idx) => context.read<FormulaEditorBloc>().add(FormulaEditorEvent.constantRemoved(idx)),
                    onChanged: (idx, item) => context.read<FormulaEditorBloc>().add(FormulaEditorEvent.constantUpdated(idx, item)),
                  ),

                AppSpacing.hL,
                _buildSectionHeader(
                  context,
                  title: AppStrings.outputParameters,
                  icon: Icons.output_outlined,
                  type: ParameterType.output,
                  isExpanded: _expandedSections.contains(ParameterType.output),
                  error: state.showFieldErrors && state.formula.outputs.isEmpty ? AppStrings.errorNoOutputs : null,
                  onToggle: () => setState(() => _expandedSections.contains(ParameterType.output) 
                      ? _expandedSections.remove(ParameterType.output) 
                      : _expandedSections.add(ParameterType.output)),
                  onAdd: () => context.read<FormulaEditorBloc>().add(const FormulaEditorEvent.outputAdded()),
                ),
                if (_expandedSections.contains(ParameterType.output))
                  _buildParameterList(
                    items: state.formula.outputs,
                    type: ParameterType.output,
                    availableVariables: [
                      ...state.formula.inputs.map((e) => e.variableName),
                      ...state.formula.constants.map((e) => e.variableName),
                    ],
                    showErrors: state.showFieldErrors,
                    onReorder: (oldIdx, newIdx) => context.read<FormulaEditorBloc>().add(FormulaEditorEvent.reordered(oldIdx, newIdx, ParameterType.output)),
                    onRemove: (idx) => context.read<FormulaEditorBloc>().add(FormulaEditorEvent.outputRemoved(idx)),
                    onChanged: (idx, item) => context.read<FormulaEditorBloc>().add(FormulaEditorEvent.outputUpdated(idx, item)),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required String title,
    required IconData icon,
    required ParameterType type,
    required bool isExpanded,
    required VoidCallback onToggle,
    required VoidCallback onAdd,
    String? error,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onToggle,
          borderRadius: BorderRadius.circular(AppSpacing.borderRadiusS),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
            child: Row(
              children: [
                Icon(isExpanded ? Icons.expand_more : Icons.chevron_right),
                AppSpacing.wS,
                Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
                AppSpacing.wS,
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    // Prevent toggle when clicking add
                    onAdd();
                  },
                  icon: const Icon(Icons.add_circle_outline, size: 24),
                  color: Theme.of(context).colorScheme.primary,
                  tooltip: AppStrings.add,
                ),
              ],
            ),
          ),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(left: 40.0, bottom: 8.0),
            child: Text(
              error,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.red),
            ),
          ),
      ],
    );
  }

  Widget _buildParameterList({
    required List<dynamic> items,
    required ParameterType type,
    required List<String> availableVariables,
    required bool showErrors,
    required Function(int, int) onReorder,
    required Function(int) onRemove,
    required Function(int, dynamic) onChanged,
  }) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s),
        child: Center(
          child: Text(
            _getNoItemsText(type),
            style: const TextStyle(fontStyle: FontStyle.italic, color: Colors.grey),
          ),
        ),
      );
    }

    return ReorderableListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      itemCount: items.length,
      onReorder: onReorder,
      itemBuilder: (context, index) {
        return ParameterListItem(
          key: ValueKey('${type.name}_$index'),
          index: index,
          parameter: items[index],
          type: type,
          availableVariables: availableVariables,
          onRemove: () => onRemove(index),
          onChanged: (newItem) => onChanged(index, newItem),
          showErrors: showErrors,
        );
      },
    );
  }

  String _getNoItemsText(ParameterType type) {
    return AppStrings.noItemsAddedYet.replaceAll('{type}', type.name);
  }
}
