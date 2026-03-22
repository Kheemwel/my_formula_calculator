import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_bloc.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_event.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/core/router/app_routes.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';
import 'package:my_formula_calculator/core/constants/app_spacing.dart';

class FormulaCard extends StatelessWidget {
  final Formula formula;
  final VoidCallback onTap;
  final bool isGrid;

  final SortOption sortBy;

  const FormulaCard({
    super.key,
    required this.formula,
    required this.onTap,
    this.isGrid = false,
    this.sortBy = SortOption.dateCreated,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: isGrid
          ? EdgeInsets.zero
          : const EdgeInsets.symmetric(
              horizontal: AppSpacing.l,
              vertical: AppSpacing.s,
            ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.borderRadiusL),
        child: Padding(
          padding: isGrid ? AppSpacing.edgeInsetsS : AppSpacing.edgeInsetsM,
          child: isGrid ? _buildGridLayout(context) : _buildListLayout(context),
        ),
      ),
    );
  }

  Widget _buildListLayout(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        _buildEmojiContainer(theme),
        AppSpacing.wL,
        Expanded(child: _buildTextContent(theme, isList: true)),
        const SizedBox(width: 8),
        _buildFavoriteButton(context, theme),
        _buildMenuButton(context, theme),
        Icon(
          Icons.chevron_right_rounded,
          color: theme.colorScheme.outlineVariant,
        ),
      ],
    );
  }

  Widget _buildGridLayout(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, right: 28),
          child: Row(
            children: [
              _buildEmojiContainer(theme),
              AppSpacing.wM,
              Expanded(child: _buildTextContent(theme, isList: false)),
            ],
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: SizedBox(
            width: 40,
            height: 40,
            child: _buildFavoriteButton(context, theme),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: SizedBox(
            width: 40,
            height: 40,
            child: _buildMenuButton(context, theme),
          ),
        ),
      ],
    );
  }

  Widget _buildTextContent(ThemeData theme, {required bool isList}) {
    final showDate = sortBy != SortOption.alphabetical;
    final date = sortBy == SortOption.dateCreated
        ? formula.createdAt
        : formula.lastModified;
    final dateLabel = sortBy == SortOption.dateCreated
        ? AppStrings.createdPrefix
        : AppStrings.modifiedPrefix;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          formula.title,
          style:
              (isList
                      ? theme.textTheme.titleMedium
                      : theme.textTheme.titleSmall)
                  ?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: isList ? -0.2 : 0,
                    fontSize: isList ? null : 13,
                  ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          formula.description.isEmpty
              ? AppStrings.tapToCalculate
              : formula.description,
          style:
              (isList ? theme.textTheme.bodySmall : theme.textTheme.labelSmall)
                  ?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant.withValues(
                      alpha: isList ? 0.70 : 0.58,
                    ),
                    fontSize: isList ? null : 11,
                  ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (showDate) ...[
          const SizedBox(height: 4),
          Text(
            '$dateLabel ${_formatDate(date)}',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.primary.withValues(alpha: 0.8),
              fontWeight: FontWeight.w500,
              fontSize: isList ? 10 : 9,
            ),
          ),
        ],
      ],
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        if (difference.inMinutes == 0) return AppStrings.justNow;
        return '${difference.inMinutes}${AppStrings.minsAgo}';
      }
      return '${difference.inHours}${AppStrings.hoursAgo}';
    } else if (difference.inDays == 1) {
      return AppStrings.yesterday;
    } else if (difference.inDays < 7) {
      return '${difference.inDays}${AppStrings.daysAgo}';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  Widget _buildEmojiContainer(ThemeData theme) {
    return Container(
      width: isGrid ? 48 : 60,
      height: isGrid ? 48 : 60,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppSpacing.borderRadiusL),
      ),
      alignment: Alignment.center,
      child: Text(formula.emoji, style: TextStyle(fontSize: isGrid ? 24 : 32)),
    );
  }

  Widget _buildFavoriteButton(BuildContext context, ThemeData theme) {
    return IconButton(
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      splashRadius: isGrid ? 18 : 24,
      icon: Icon(
        formula.isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
        color: formula.isFavorite
            ? theme.colorScheme.primary
            : theme.colorScheme.outlineVariant,
        size: isGrid ? 20 : 24,
      ),
      onPressed: () {
        context.read<HomeBloc>().add(
          HomeEvent.favoriteToggled(formula.id, !formula.isFavorite),
        );
      },
    );
  }

  Widget _buildMenuButton(BuildContext context, ThemeData theme) {
    return PopupMenuButton<String>(
      padding: isGrid ? EdgeInsets.zero : const EdgeInsets.all(8.0),
      constraints: isGrid ? const BoxConstraints(minWidth: 44, minHeight: 44) : null,
      splashRadius: isGrid ? 18 : 24,
      icon: Icon(
        Icons.more_vert_rounded,
        color: theme.colorScheme.outlineVariant,
        size: isGrid ? 20 : 24,
      ),
      onSelected: (value) async {
        if (value == 'edit') {
          context.push(AppRoutes.editor, extra: formula);
        } else if (value == 'delete') {
          final confirm = await _showDeleteDialog(context);
          if (confirm == true && context.mounted) {
            context.read<HomeBloc>().add(HomeEvent.deleteRequested(formula.id));
          }
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'edit',
          child: ListTile(
            leading: Icon(Icons.edit_outlined),
            title: Text(AppStrings.edit),
            contentPadding: EdgeInsets.zero,
            dense: true,
          ),
        ),
        const PopupMenuItem(
          value: 'delete',
          child: ListTile(
            leading: Icon(Icons.delete_outline, color: Colors.red),
            title: Text(AppStrings.delete, style: TextStyle(color: Colors.red)),
            contentPadding: EdgeInsets.zero,
            dense: true,
          ),
        ),
      ],
    );
  }

  Future<bool?> _showDeleteDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.deleteFormulaTitle),
        content: Text(
          '${AppStrings.deleteFormulaConfirmPrefix}${formula.title}${AppStrings.deleteFormulaConfirmSuffix}',
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(false),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () => context.pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );
  }
}
