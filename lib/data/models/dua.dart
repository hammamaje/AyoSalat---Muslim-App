// Represents a single Dua (supplication/prayer)

class Dua {
  
  final String id;

  
  final String category;

  
  final String categoryAr;

  
  final String categoryId;

  
  final String arabicText;

  
  final String transliteration;

  
  final String englishTranslation;

  
  final String indonesianTranslation;

  
  final String? origin;

  
  final String? audioUrl;

  
  final bool isFavorite;

  
  final DateTime? addedDate;

  Dua({
    required this.id,
    required this.category,
    required this.categoryAr,
    required this.categoryId,
    required this.arabicText,
    required this.transliteration,
    required this.englishTranslation,
    required this.indonesianTranslation,
    this.origin,
    this.audioUrl,
    this.isFavorite = false,
    this.addedDate,
  });

  /// Create a copy of this Dua with some fields replaced
  Dua copyWith({
    String? id,
    String? category,
    String? categoryAr,
    String? categoryId,
    String? arabicText,
    String? transliteration,
    String? englishTranslation,
    String? indonesianTranslation,
    String? origin,
    String? audioUrl,
    bool? isFavorite,
    DateTime? addedDate,
  }) {
    return Dua(
      id: id ?? this.id,
      category: category ?? this.category,
      categoryAr: categoryAr ?? this.categoryAr,
      categoryId: categoryId ?? this.categoryId,
      arabicText: arabicText ?? this.arabicText,
      transliteration: transliteration ?? this.transliteration,
      englishTranslation: englishTranslation ?? this.englishTranslation,
      indonesianTranslation: indonesianTranslation ?? this.indonesianTranslation,
      origin: origin ?? this.origin,
      audioUrl: audioUrl ?? this.audioUrl,
      isFavorite: isFavorite ?? this.isFavorite,
      addedDate: addedDate ?? this.addedDate,
    );
  }

  @override
  String toString() => 'Dua(id: $id, category: $category)';
}

/// Represents a Dua Category
class DuaCategory {
  final String id;
  final String name;
  final String nameAr;
  final String description;
  final int duaCount;
  final String icon;

  const DuaCategory({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.description,
    required this.duaCount,
    required this.icon,
  });

  @override
  String toString() => 'DuaCategory(id: $id, name: $name)';
}
