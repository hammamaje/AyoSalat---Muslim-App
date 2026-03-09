import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ayosalat/core/providers/dua_provider.dart';
import 'package:ayosalat/data/models/dua.dart';
import 'package:ayosalat/features/dua/presentation/dua_detail_screen.dart';
import 'package:ayosalat/features/dua/presentation/widgets/dua_widgets.dart';
import 'package:ayosalat/l10n/app_localizations.dart';

/// Main Dua screen showing categories and search
class DuaScreenImpl extends ConsumerWidget {
  const DuaScreenImpl({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(duaCategoriesProvider);
    final searchQuery = ref.watch(duaSearchQueryProvider);
    final viewMode = ref.watch(duaViewModeProvider);

    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        // Filter row: Categories / Favorites toggle
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: SegmentedButton<DuaViewMode>(
            segments: [
              ButtonSegment(
                value: DuaViewMode.list,
                icon: Icon(Icons.category_outlined),
                label: Text(l10n.duaCategories),
              ),
              ButtonSegment(
                value: DuaViewMode.favorites,
                icon: Icon(Icons.favorite_outline),
                label: Text(l10n.duaFavoritesTab),
              ),
            ],
            selected: {viewMode == DuaViewMode.favorites ? DuaViewMode.favorites : DuaViewMode.list},
            onSelectionChanged: (selected) {
              ref.read(duaViewModeProvider.notifier).state = selected.first;
            },
          ),
        ),
        // Search bar
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: TextField(
            onChanged: (value) {
              ref.read(duaSearchQueryProvider.notifier).state = value;
            },
            decoration: InputDecoration(
              hintText: l10n.duaSearchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        ref.read(duaSearchQueryProvider.notifier).state = '';
                      },
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            ),
          ),
        ),
        // View content based on search/favorites
        Expanded(
          child: searchQuery.isNotEmpty
              ? const _SearchResultsView()
              : viewMode == DuaViewMode.favorites
                  ? const _FavoritesView()
                  : _CategoriesView(categories: categories),
        ),
      ],
    );
  }
}

/// Categories grid view
class _CategoriesView extends StatelessWidget {
  final AsyncValue<List<DuaCategory>> categories;

  const _CategoriesView({required this.categories});

  @override
  Widget build(BuildContext context) {
    return categories.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('${AppLocalizations.of(context).error}: $err')),
      data: (cats) {
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: cats.length,
          itemBuilder: (context, index) {
            final category = cats[index];
            return DuaCategoryCard(
              category: category,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => DuaCategoryListScreen(
                      categoryId: category.id,
                      categoryName: category.name,
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

/// Search results view
class _SearchResultsView extends ConsumerWidget {
  const _SearchResultsView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(filteredDuasProvider);

    return results.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('${AppLocalizations.of(context).error}: $err')),
      data: (duas) {
        if (duas.isEmpty) {
          return Center(child: Text(AppLocalizations.of(context).duaNoResults));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: duas.length,
          itemBuilder: (context, index) {
            final dua = duas[index];
            return DuaCard(
              dua: dua,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => DuaDetailScreen(dua: dua),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}

/// Favorites view
class _FavoritesView extends ConsumerWidget {
  const _FavoritesView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteDuasProvider);

    return favorites.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('${AppLocalizations.of(context).error}: $err')),
      data: (duas) {
        if (duas.isEmpty) {
          return Center(child: Text(AppLocalizations.of(context).noFavoriteDuas));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: duas.length,
          itemBuilder: (context, index) {
            final dua = duas[index];
            return DuaCard(
              dua: dua,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => DuaDetailScreen(dua: dua),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
