// Represents a single phrase in a Dzikir program

class DzkirPhrase {
  
  final String id;

  
  final String text;

  
  final String arabicText;

  
  final int count;

  
  final int order;

  DzkirPhrase({
    required this.id,
    required this.text,
    required this.arabicText,
    required this.count,
    required this.order,
  });

  @override
  String toString() => 'DzkirPhrase(text: $text, count: $count)';
}

/// Represents a preset or custom Dzikir program

class DzkirProgram  {
  
  final String id;

  
  final String name;

  
  final String description;

  
  final List<DzkirPhrase> phrases;

  
  final int totalCount;

  
  final DateTime createdAt;

  
  final bool isPreset;

  DzkirProgram({
    required this.id,
    required this.name,
    required this.description,
    required this.phrases,
    required this.totalCount,
    required this.createdAt,
    required this.isPreset,
  });

  DzkirProgram copyWith({
    String? id,
    String? name,
    String? description,
    List<DzkirPhrase>? phrases,
    int? totalCount,
    DateTime? createdAt,
    bool? isPreset,
  }) {
    return DzkirProgram(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      phrases: phrases ?? this.phrases,
      totalCount: totalCount ?? this.totalCount,
      createdAt: createdAt ?? this.createdAt,
      isPreset: isPreset ?? this.isPreset,
    );
  }

  @override
  String toString() => 'DzkirProgram(id: $id, name: $name, totalCount: $totalCount)';
}

/// Tracks progress of a current Dzikir session

class DzkirSession  {
  
  final String id;

  
  final String programId;

  
  final DateTime startTime;

  
  DateTime? endTime;

  
  final List<DzkirPhraseProgress> progress;

  
  bool completed;

  
  int currentPhraseIndex;

  DzkirSession({
    required this.id,
    required this.programId,
    required this.startTime,
    this.endTime,
    required this.progress,
    this.completed = false,
    this.currentPhraseIndex = 0,
  });

  int get totalCount => progress.fold<int>(0, (sum, p) => sum + p.totalCount);

  int get completedCount => progress.fold<int>(0, (sum, p) => sum + p.currentCount);

  double get progressPercent => totalCount > 0 ? (completedCount / totalCount) : 0.0;

  DzkirSession copyWith({
    String? id,
    String? programId,
    DateTime? startTime,
    DateTime? endTime,
    List<DzkirPhraseProgress>? progress,
    bool? completed,
    int? currentPhraseIndex,
  }) {
    return DzkirSession(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      progress: progress ?? this.progress,
      completed: completed ?? this.completed,
      currentPhraseIndex: currentPhraseIndex ?? this.currentPhraseIndex,
    );
  }

  @override
  String toString() => 'DzkirSession(id: $id, programId: $programId)';
}

/// Tracks progress of a single phrase within a session

class DzkirPhraseProgress  {
  
  final String phraseId;

  
  final String phraseText;

  
  final int totalCount;

  
  int currentCount;

  
  DateTime? completedAt;

  DzkirPhraseProgress({
    required this.phraseId,
    required this.phraseText,
    required this.totalCount,
    this.currentCount = 0,
    this.completedAt,
  });

  bool get isCompleted => currentCount >= totalCount;

  void increment() {
    if (!isCompleted) {
      currentCount++;
      if (isCompleted) {
        completedAt = DateTime.now();
      }
    }
  }

  void reset() {
    currentCount = 0;
    completedAt = null;
  }

  @override
  String toString() =>
      'DzkirPhraseProgress(phraseId: $phraseId, $currentCount/$totalCount)';
}

