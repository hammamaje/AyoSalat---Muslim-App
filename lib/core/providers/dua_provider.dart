import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ayosalat/data/models/dua.dart';
import 'package:ayosalat/data/repositories/dua_repository.dart';

// Repository provider
final duaRepositoryProvider = Provider<DuaRepository>((ref) {
  return DuaRepository.instance;
});

// Dua categories provider (non-autoDispose to keep in memory)
final duaCategoriesProvider = FutureProvider<List<DuaCategory>>((ref) async {
  final repo = ref.watch(duaRepositoryProvider);
  return repo.getCategories();
});

// Duas by category provider
final duaByCategoryProvider = FutureProvider.family<List<Dua>, String>(
  (ref, categoryId) async {
    final repo = ref.watch(duaRepositoryProvider);
    return repo.getDuasByCategory(categoryId);
  },
);

// All duas provider (non-autoDispose for cache)
final allDuasProvider = FutureProvider<List<Dua>>((ref) async {
  final repo = ref.watch(duaRepositoryProvider);
  return repo.getAllDuas();
});

// Favorite duas IDs provider
final favoriteDuaIdsProvider = FutureProvider<Set<String>>((ref) async {
  final repo = ref.watch(duaRepositoryProvider);
  return repo.getFavoriteDuaIds();
});

// Favorite duas provider
final favoriteDuasProvider = FutureProvider<List<Dua>>((ref) async {
  final repo = ref.watch(duaRepositoryProvider);
  return repo.getFavoriteDuas();
});

// Search query provider
final duaSearchQueryProvider = StateProvider<String>((ref) => '');

// Filtered duas based on search
final filteredDuasProvider = FutureProvider<List<Dua>>((ref) async {
  final repo = ref.watch(duaRepositoryProvider);
  final query = ref.watch(duaSearchQueryProvider);

  if (query.isEmpty) {
    return repo.getAllDuas();
  }

  return repo.searchDuas(query);
});

// Selected category provider (for category view)
final selectedDuaCategoryProvider = StateProvider<String>((ref) => 'morning');

// Duas in selected category
final duasInSelectedCategoryProvider = FutureProvider<List<Dua>>((ref) async {
  final categoryId = ref.watch(selectedDuaCategoryProvider);
  final repo = ref.watch(duaRepositoryProvider);
  return repo.getDuasByCategory(categoryId);
});

// Check if a specific dua is favorite (cached, not autoDispose)
final isDuaFavoriteProvider = FutureProvider.family<bool, String>(
  (ref, duaId) async {
    final repo = ref.watch(duaRepositoryProvider);
    return repo.isFavoriteDua(duaId);
  },
);

// Provider to toggle favorite status
final toggleDuaFavoriteProvider = FutureProvider.family.autoDispose<void, String>(
  (ref, duaId) async {
    final repo = ref.watch(duaRepositoryProvider);
    final isFavorite = await repo.isFavoriteDua(duaId);

    if (isFavorite) {
      await repo.removeFavoriteDua(duaId);
    } else {
      await repo.saveFavoriteDua(duaId);
    }

    // Invalidate providers to refresh UI
    ref.invalidate(favoriteDuaIdsProvider);
    ref.invalidate(favoriteDuasProvider);
    ref.invalidate(isDuaFavoriteProvider(duaId));
  },
);

// Dua view mode (list, grid, or favorites)
final duaViewModeProvider = StateProvider<DuaViewMode>((ref) => DuaViewMode.list);

enum DuaViewMode { list, favorites, search }


