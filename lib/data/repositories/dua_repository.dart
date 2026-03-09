import 'package:hive_flutter/hive_flutter.dart';
import 'package:ayosalat/data/datasources/dua_data_source.dart';
import 'package:ayosalat/data/models/dua.dart';

/// Repository for Dua data management
class DuaRepository {
  static final DuaRepository _instance = DuaRepository._();

  factory DuaRepository() {
    return _instance;
  }

  DuaRepository._();

  static DuaRepository get instance => _instance;

  static const String _favoritesBoxName = 'dua_favorites';
  
  // Cache the Hive box to avoid repeated openBox calls
  Box<bool>? _favoritesBox;
  
  /// Get or open the favorites box (cached)
  Future<Box<bool>> _getFavoritesBox() async {
    if (_favoritesBox != null && _favoritesBox!.isOpen) {
      return _favoritesBox!;
    }
    _favoritesBox = await Hive.openBox<bool>(_favoritesBoxName);
    return _favoritesBox!;
  }

  /// Get all dua categories
  Future<List<DuaCategory>> getCategories() async {
    return DuaDataSource.categories;
  }

  /// Get duas by category
  Future<List<Dua>> getDuasByCategory(String categoryId) async {
    return DuaDataSource.getDuasByCategory(categoryId);
  }

  /// Get a single dua by ID
  Future<Dua?> getDuaById(String duaId) async {
    try {
      return DuaDataSource.allDuas.firstWhere((dua) => dua.id == duaId);
    } catch (e) {
      return null;
    }
  }

  /// Get all duas
  Future<List<Dua>> getAllDuas() async {
    return DuaDataSource.allDuas;
  }

  /// Save a dua as favorite
  Future<void> saveFavoriteDua(String duaId) async {
    try {
      final box = await _getFavoritesBox();
      await box.put(duaId, true);
    } catch (e) {
      rethrow;
    }
  }

  /// Remove a dua from favorites
  Future<void> removeFavoriteDua(String duaId) async {
    try {
      final box = await _getFavoritesBox();
      await box.delete(duaId);
    } catch (e) {
      rethrow;
    }
  }

  /// Check if a dua is favorited
  Future<bool> isFavoriteDua(String duaId) async {
    try {
      final box = await _getFavoritesBox();
      return box.get(duaId, defaultValue: false) ?? false;
    } catch (e) {
      return false;
    }
  }

  /// Get all favorite duas
  Future<List<Dua>> getFavoriteDuas() async {
    try {
      final box = await _getFavoritesBox();
      final favoriteIds = box.keys.cast<String>().toList();
      return DuaDataSource.allDuas
          .where((dua) => favoriteIds.contains(dua.id))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Get favorite IDs
  Future<Set<String>> getFavoriteDuaIds() async {
    try {
      final box = await _getFavoritesBox();
      return box.keys.cast<String>().toSet();
    } catch (e) {
      return {};
    }
  }

  /// Search duas
  Future<List<Dua>> searchDuas(String query) async {
    if (query.isEmpty) {
      return DuaDataSource.allDuas;
    }

    final lowerQuery = query.toLowerCase();
    return DuaDataSource.allDuas
        .where((dua) =>
            dua.arabicText.toLowerCase().contains(lowerQuery) ||
            dua.transliteration.toLowerCase().contains(lowerQuery) ||
            dua.englishTranslation.toLowerCase().contains(lowerQuery) ||
            dua.indonesianTranslation.toLowerCase().contains(lowerQuery) ||
            dua.category.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Clear all favorites
  Future<void> clearAllFavorites() async {
    try {
      final box = await _getFavoritesBox();
      await box.clear();
    } catch (e) {
      rethrow;
    }
  }
}
