import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_bloc.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_event.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_state.dart';
import 'package:my_formula_calculator/features/home/presentation/widgets/formula_card.dart';
import 'package:my_formula_calculator/features/formula/domain/entities/formula.dart';
import 'package:my_formula_calculator/core/constants/app_strings.dart';
import 'package:my_formula_calculator/core/constants/app_spacing.dart';
import 'package:my_formula_calculator/core/router/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeView();
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.homeTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            onPressed: () => context.push(AppRoutes.history),
          ),
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () => context.push(AppRoutes.help),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push(AppRoutes.settings),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return state.map(
            initial: (_) => const Center(child: CircularProgressIndicator()),
            loading: (_) => const Center(child: CircularProgressIndicator()),
            failure: (state) => Center(child: Text('Error: ${state.message}')),
            loaded: (state) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: SearchBar(
                            hintText: AppStrings.searchHint,
                            leading: const Icon(Icons.search),
                            onChanged: (query) {
                              context.read<HomeBloc>().add(
                                HomeEvent.searchQueryChanged(query),
                              );
                            },
                          ),
                        ),
                        AppSpacing.wS,
                        IconButton(
                          icon: Icon(
                            state.isGridView
                                ? Icons.view_list_rounded
                                : Icons.grid_view_rounded,
                          ),
                          onPressed: () {
                            context.read<HomeBloc>().add(
                                  const HomeEvent.viewModeToggled(),
                                );
                          },
                          tooltip: state.isGridView
                              ? 'Switch to List View'
                              : 'Switch to Grid View',
                        ),
                      ],
                    ),
                  ),
                  _buildSortChips(context, state.sortBy),
                  AppSpacing.hS,
                  Expanded(
                    child: state.displayedFormulas.isEmpty
                        ? _buildEmptyState(
                            context,
                            state.searchQuery.isNotEmpty,
                          )
                        : RefreshIndicator(
                            onRefresh: () async {
                              context.read<HomeBloc>().add(
                                const HomeEvent.refreshRequested(),
                              );
                            },
                            child: LayoutBuilder(
                              builder: (context, constraints) {
                                final useGrid = state.isGridView;
                                final favorites = state.displayedFormulas
                                    .where((f) => f.isFavorite)
                                    .toList();
                                final standard = state.displayedFormulas
                                    .where((f) => !f.isFavorite)
                                    .toList();

                                return CustomScrollView(
                                  slivers: [
                                    if (favorites.isNotEmpty) ...[
                                      _buildSliverHeader(
                                        context,
                                        AppStrings.favoritesHeader,
                                      ),
                                        if (useGrid)
                                          _buildSliverGrid(
                                            context,
                                            favorites,
                                            state.sortBy,
                                          )
                                        else
                                          _buildSliverList(
                                            context,
                                            favorites,
                                            state.sortBy,
                                          ),
                                      ],
                                      if (standard.isNotEmpty) ...[
                                        _buildSliverHeader(
                                          context,
                                          favorites.isEmpty
                                              ? AppStrings.allFormulasHeader
                                              : AppStrings.otherFormulasHeader,
                                        ),
                                        if (useGrid)
                                          _buildSliverGrid(
                                            context,
                                            standard,
                                            state.sortBy,
                                          )
                                        else
                                          _buildSliverList(
                                            context,
                                            standard,
                                            state.sortBy,
                                          ),
                                      ],
                                    const SliverPadding(
                                      padding: EdgeInsets.only(bottom: 80),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                  ),
                ],
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await context.push(AppRoutes.editor);
          if (context.mounted) {
            context.read<HomeBloc>().add(const HomeEvent.refreshRequested());
          }
        },
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.newFormula),
      ),
    );
  }

  Widget _buildSliverHeader(BuildContext context, String title) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 24, 16, 8),
      sliver: SliverToBoxAdapter(
        child: Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  Widget _buildSliverGrid(
    BuildContext context,
    List<Formula> formulas,
    SortOption sortBy,
  ) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 300,
          childAspectRatio: 2.2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => _buildFormulaCard(
            context,
            formulas[index],
            sortBy,
            isGrid: true,
          ),
          childCount: formulas.length,
        ),
      ),
    );
  }

  Widget _buildSliverList(
    BuildContext context,
    List<Formula> formulas,
    SortOption sortBy,
  ) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => _buildFormulaCard(
          context,
          formulas[index],
          sortBy,
          isGrid: false,
        ),
        childCount: formulas.length,
      ),
    );
  }

  Widget _buildFormulaCard(
    BuildContext context,
    Formula formula,
    SortOption sortBy, {
    required bool isGrid,
  }) {
    return FormulaCard(
      formula: formula,
      isGrid: isGrid,
      sortBy: sortBy,
      onTap: () async {
        await context.push(
          AppRoutes.calculator,
          extra: {AppRoutes.argFormula: formula, AppRoutes.argIsPreview: false},
        );
      },
    );
  }

  Widget _buildSortChips(BuildContext context, SortOption currentSort) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: SortOption.values.map((option) {
          final isSelected = currentSort == option;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(_getSortOptionLabel(option)),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  context.read<HomeBloc>().add(HomeEvent.sortByChanged(option));
                }
              },
              showCheckmark: true,
              labelStyle: TextStyle(
                fontSize: 12,
                color: isSelected
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : Theme.of(context).colorScheme.onSurface,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 4),
              visualDensity: VisualDensity.compact,
            ),
          );
        }).toList(),
      ),
    );
  }

  String _getSortOptionLabel(SortOption option) {
    switch (option) {
      case SortOption.alphabetical:
        return AppStrings.sortAlphabetical;
      case SortOption.dateCreated:
        return AppStrings.sortDateCreated;
      case SortOption.lastModified:
        return AppStrings.sortLastModified;
    }
  }

  Widget _buildEmptyState(BuildContext context, bool isSearching) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isSearching ? Icons.search_off : Icons.calculate_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            isSearching ? AppStrings.noFormulasFound : AppStrings.noFormulasYet,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          if (!isSearching)
            Text(
              AppStrings.createFirstFormula,
              style: Theme.of(context).textTheme.bodySmall,
            ),
        ],
      ),
    );
  }
}
