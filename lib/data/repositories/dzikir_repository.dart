import 'package:ayosalat/data/models/dzikir.dart';

/// Repository for Dzikir programs and sessions
class DzkirRepository {
  static final DzkirRepository _instance = DzkirRepository._();

  factory DzkirRepository() {
    return _instance;
  }

  DzkirRepository._();

  static DzkirRepository get instance => _instance;

  /// Get all preset dzikir programs
  List<DzkirProgram> getPresetPrograms() {
    return [
      _getTasbeehProgram(),
      _getSalatTasbiahProgram(),
    ];
  }

  /// Get a program by ID
  DzkirProgram? getProgramById(String programId) {
    final programs = getPresetPrograms();
    try {
      return programs.firstWhere((p) => p.id == programId);
    } catch (e) {
      return null;
    }
  }

  /// Create a new session from a program
  DzkirSession createSessionFromProgram(DzkirProgram program) {
    final progress = program.phrases
        .map((phrase) => DzkirPhraseProgress(
              phraseId: phrase.id,
              phraseText: phrase.text,
              totalCount: phrase.count,
            ))
        .toList();

    return DzkirSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      programId: program.id,
      startTime: DateTime.now(),
      progress: progress,
    );
  }

  /// Get Tasbeeh program (33 Subhanallah, 33 Alhamdulillah, 34 Allahu Akbar)
  DzkirProgram _getTasbeehProgram() {
    return DzkirProgram(
      id: 'tasbeeh',
      name: 'Tasbeeh Program',
      description: '33 Subhanallah, 33 Alhamdulillah, 34 Allahu Akbar',
      phrases: [
        DzkirPhrase(
          id: 'tasbeeh_subhanallah',
          text: 'Subhanallah',
          arabicText: 'سبحان الله',
          count: 33,
          order: 1,
        ),
        DzkirPhrase(
          id: 'tasbeeh_alhamdulillah',
          text: 'Alhamdulillah',
          arabicText: 'الحمد لله',
          count: 33,
          order: 2,
        ),
        DzkirPhrase(
          id: 'tasbeeh_allahu_akbar',
          text: 'Allahu Akbar',
          arabicText: 'الله أكبر',
          count: 34,
          order: 3,
        ),
      ],
      totalCount: 100,
      createdAt: DateTime.now(),
      isPreset: true,
    );
  }

  /// Get Salat Tasbiah program
  /// 15 cycles × (15 Subhanallah + 15 Alhamdulillah + 15 Allahu Akbar + 10 Salawat)
  DzkirProgram _getSalatTasbiahProgram() {
    return DzkirProgram(
      id: 'salat_tasbiah',
      name: 'Salat Tasbiah Program',
      description:
          '15 cycles of (15 Subhanallah + 15 Alhamdulillah + 15 Allahu Akbar + 10 Salawat)',
      phrases: [
        DzkirPhrase(
          id: 'salat_tasbiah_subhanallah',
          text: 'Subhanallah',
          arabicText: 'سبحان الله',
          count: 225, // 15 × 15
          order: 1,
        ),
        DzkirPhrase(
          id: 'salat_tasbiah_alhamdulillah',
          text: 'Alhamdulillah',
          arabicText: 'الحمد لله',
          count: 225, // 15 × 15
          order: 2,
        ),
        DzkirPhrase(
          id: 'salat_tasbiah_allahu_akbar',
          text: 'Allahu Akbar',
          arabicText: 'الله أكبر',
          count: 225, // 15 × 15
          order: 3,
        ),
        DzkirPhrase(
          id: 'salat_tasbiah_salawat',
          text: 'Allahumma salli ala Muhammad',
          arabicText: 'اللهم صلى على محمد',
          count: 150, // 15 × 10
          order: 4,
        ),
      ],
      totalCount: 825, // 225 + 225 + 225 + 150
      createdAt: DateTime.now(),
      isPreset: true,
    );
  }
}
