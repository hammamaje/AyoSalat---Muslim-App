import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ayosalat/data/models/dzikir.dart';
import 'package:ayosalat/data/repositories/dzikir_repository.dart';

// Repository provider
final dzkirRepositoryProvider = Provider<DzkirRepository>((ref) {
  return DzkirRepository.instance;
});

// Get all preset dzikir programs
final dzkirProgramsProvider = Provider<List<DzkirProgram>>((ref) {
  final repo = ref.watch(dzkirRepositoryProvider);
  return repo.getPresetPrograms();
});

// Current dzikir session provider
final currentDzkirSessionProvider = StateProvider<DzkirSession?>((ref) => null);

// State notifier for managing dzikir progress
class DzkirProgressNotifier extends StateNotifier<DzkirSession?> {
  DzkirProgressNotifier() : super(null);

  /// Start a new dzikir session from a program
  void startSession(DzkirProgram program) {
    final repo = DzkirRepository.instance;
    final session = repo.createSessionFromProgram(program);
    state = session;
  }

  /// Increment current phrase count
  void incrementPhrase(void Function() onCompleted) {
    if (state == null) return;

    final session = state!;
    if (session.currentPhraseIndex >= session.progress.length) return;

    // Increment current phrase
    session.progress[session.currentPhraseIndex].increment();

    // Check if current phrase is completed
    if (session.progress[session.currentPhraseIndex].isCompleted) {
      // Auto-advance to next phrase if not the last one
      if (session.currentPhraseIndex < session.progress.length - 1) {
        session.currentPhraseIndex++;
      } else {
        // All phrases completed
        session.completed = true;
        session.endTime = DateTime.now();
        // Notify caller so the view can transition
        state = session.copyWith();
        onCompleted();
        return;
      }
    }

    // Trigger state update
    state = session.copyWith();
  }

  /// Reset current phrase
  void resetPhrase() {
    if (state == null) return;

    final session = state!;
    if (session.currentPhraseIndex >= session.progress.length) return;

    session.progress[session.currentPhraseIndex].reset();
    state = session.copyWith();
  }

  /// Reset entire session
  void resetSession() {
    if (state == null) return;

    final session = state!;
    for (var phrase in session.progress) {
      phrase.reset();
    }
    session.currentPhraseIndex = 0;
    session.completed = false;
    session.endTime = null;

    state = session.copyWith();
  }

  /// Jump to specific phrase
  void jumpToPhrase(int phraseIndex) {
    if (state == null) return;

    final session = state!;
    if (phraseIndex >= 0 && phraseIndex < session.progress.length) {
      session.currentPhraseIndex = phraseIndex;
      state = session.copyWith();
    }
  }

  /// Complete session
  void completeSession() {
    if (state == null) return;

    final session = state!;
    session.completed = true;
    session.endTime = DateTime.now();

    state = session.copyWith();
  }

  /// End session without completing
  void endSession() {
    state = null;
  }
}

// Dzikir progress notifier provider
final dzkirProgressProvider =
    StateNotifierProvider.autoDispose<DzkirProgressNotifier, DzkirSession?>(
  (ref) => DzkirProgressNotifier(),
);

// Current phrase in session
final currentDzkirPhraseProvider = Provider.autoDispose<DzkirPhraseProgress?>(
  (ref) {
    final session = ref.watch(dzkirProgressProvider);
    if (session == null || session.currentPhraseIndex >= session.progress.length) {
      return null;
    }
    return session.progress[session.currentPhraseIndex];
  },
);

// Total progress percentage
final dzkirProgressPercentProvider = Provider.autoDispose<double>((ref) {
  final session = ref.watch(dzkirProgressProvider);
  if (session == null) return 0.0;
  return session.progressPercent;
});

// Check if session is completed
final isSessionCompletedProvider = Provider.autoDispose<bool>((ref) {
  final session = ref.watch(dzkirProgressProvider);
  return session?.completed ?? false;
});

// Session duration
final sessionDurationProvider = Provider.autoDispose<Duration>((ref) {
  final session = ref.watch(dzkirProgressProvider);
  if (session == null) return Duration.zero;

  final endTime = session.endTime ?? DateTime.now();
  return endTime.difference(session.startTime);
});

// Dzikir view state
enum DzkirViewState { programs, active, completed }

final dzkirViewStateProvider = StateProvider<DzkirViewState>(
  (ref) => DzkirViewState.programs,
);
