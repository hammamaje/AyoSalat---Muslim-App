import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ayosalat/core/providers/dzikir_provider.dart';
import 'package:ayosalat/core/themes/app_typography.dart';
import 'package:ayosalat/data/models/dzikir.dart';
import 'package:ayosalat/l10n/app_localizations.dart';
import 'package:ayosalat/shared/widgets/islamic_card.dart';

/// Dzikir screen with program selection and counter
class DzkirScreen extends ConsumerWidget {
  const DzkirScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final programs = ref.watch(dzkirProgramsProvider);
    final session = ref.watch(dzkirProgressProvider);
    final viewState = ref.watch(dzkirViewStateProvider);

    // Show different views based on state
    if (viewState == DzkirViewState.programs) {
      if (session != null) {
        // Resume session
        return _DzkirCounterView(session: session);
      }
      // Show program selection
      return _DzkirProgramSelectionView(programs: programs);
    } else if (viewState == DzkirViewState.active && session != null) {
      return _DzkirCounterView(session: session);
    } else if (viewState == DzkirViewState.completed && session != null) {
      return _DzkirCompletionView(session: session);
    }

    // Default: show programs
    return _DzkirProgramSelectionView(programs: programs);
  }
}

/// Program selection view
class _DzkirProgramSelectionView extends StatelessWidget {
  final List<DzkirProgram> programs;

  const _DzkirProgramSelectionView({required this.programs});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: programs.length,
      itemBuilder: (context, index) {
        final program = programs[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: DzkirProgramCard(program: program),
        );
      },
    );
  }
}

/// Program card for selection
class DzkirProgramCard extends ConsumerWidget {
  final DzkirProgram program;

  const DzkirProgramCard({super.key, required this.program});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IslamicCard(
      patternOpacity: 0.03,
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: () {
          // Start new session
          ref.read(dzkirProgressProvider.notifier).startSession(program);
          ref.read(dzkirViewStateProvider.notifier).state = DzkirViewState.active;
        },
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                program.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                program.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              // Phrase breakdown
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: program.phrases.map((phrase) {
                  return Chip(
                    label: Text(
                      '${phrase.text} (${phrase.count})',
                      style: const TextStyle(fontSize: 11),
                    ),
                    padding: EdgeInsets.zero,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    backgroundColor:
                        Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              // Total count
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  AppLocalizations.of(context).dzikirTotalCount(program.totalCount),
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
              ),
              const SizedBox(height: 16),
              // Start button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ref.read(dzkirProgressProvider.notifier).startSession(program);
                    ref.read(dzkirViewStateProvider.notifier).state =
                        DzkirViewState.active;
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: Text(AppLocalizations.of(context).dzikirStartProgram),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Counter view (active session)
class _DzkirCounterView extends ConsumerWidget {
  final DzkirSession session;

  const _DzkirCounterView({required this.session});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPhrase = ref.watch(currentDzkirPhraseProvider);
    final progress = ref.watch(dzkirProgressPercentProvider);

    if (currentPhrase == null) {
      return Center(child: Text(AppLocalizations.of(context).dzikirNoPhraseError));
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          // Header row: title + close button
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 4, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppLocalizations.of(context).dzikirCounter,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: AppLocalizations.of(context).dzikirEndSession,
                  onPressed: () {
                    ref.read(dzkirProgressProvider.notifier).endSession();
                    ref.read(dzkirViewStateProvider.notifier).state =
                        DzkirViewState.programs;
                  },
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
              ),
            ),
          ),
          // Progress text
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Progress: ${(progress * 100).toStringAsFixed(0)}%',
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
          const SizedBox(height: 32),

          // Current phrase info
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              children: [
                Text(
                  AppLocalizations.of(context).dzikirCurrentPhrase,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(height: 12),
                Text(
                  currentPhrase.phraseText,
                  textAlign: TextAlign.center,
                  style: AppTypography.arabic(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Large counter display
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 3,
              ),
            ),
            child: Column(
              children: [
                Text(
                  '${currentPhrase.currentCount}',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  '/ ${currentPhrase.totalCount}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Main increment button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
            child: SizedBox(
              width: 120,
              height: 120,
              child: FloatingActionButton.large(
                onPressed: () {
                  // Haptic feedback
                  HapticFeedback.mediumImpact();
                  ref.read(dzkirProgressProvider.notifier).incrementPhrase(() {
                    // Auto-transition to completion screen
                    ref.read(dzkirViewStateProvider.notifier).state =
                        DzkirViewState.completed;
                  });
                },
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: const Icon(Icons.add, size: 40),
              ),
            ),
          ),

          // Control buttons
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(AppLocalizations.of(context).dzikirResetPhrase),
                        content: Text(AppLocalizations.of(context).dzikirResetConfirm),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(AppLocalizations.of(context).cancel),
                          ),
                          TextButton(
                            onPressed: () {
                              ref
                                  .read(dzkirProgressProvider.notifier)
                                  .resetPhrase();
                              Navigator.pop(context);
                            },
                            child: Text(AppLocalizations.of(context).reset),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.refresh),
                  label: Text(AppLocalizations.of(context).reset),
                ),
                TextButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(AppLocalizations.of(context).dzikirEndTitle),
                        content: Text(AppLocalizations.of(context).dzikirEndConfirm),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(AppLocalizations.of(context).cancel),
                          ),
                          TextButton(
                            onPressed: () {
                              ref.read(dzkirProgressProvider.notifier).endSession();
                              ref.read(dzkirViewStateProvider.notifier).state =
                                  DzkirViewState.programs;
                              Navigator.pop(context);
                            },
                            child: Text(AppLocalizations.of(context).end),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.close),
                  label: Text(AppLocalizations.of(context).end),
                ),
              ],
            ),
          ),
        ],
      ), // Column
    ); // SingleChildScrollView
  }
}

/// Completion celebration view
class _DzkirCompletionView extends ConsumerWidget {
  final DzkirSession session;

  const _DzkirCompletionView({required this.session});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final duration = ref.watch(sessionDurationProvider);

    return SingleChildScrollView(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 32),
            // Title
            Text(
              AppLocalizations.of(context).dzikirComplete,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            // Celebration icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.withValues(alpha: 0.1),
              ),
              child: const Icon(
                Icons.check_circle,
                size: 80,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 32),

            // Completion message
            Text(
              AppLocalizations.of(context).dzikirExcellent,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context).dzikirCompleteMsg,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 32),

            // Stats
            IslamicCard(
              showBorder: true,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(AppLocalizations.of(context).dzikirTotalDhikr),
                      Text(
                        '${session.completedCount}',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(AppLocalizations.of(context).dzikirTimeSpent),
                      Text(
                        _formatDuration(duration),
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),

            // Action buttons
            Column(
              children: [
                SizedBox(
                  width: 200,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ref.read(dzkirProgressProvider.notifier).endSession();
                      ref.read(dzkirViewStateProvider.notifier).state =
                          DzkirViewState.programs;
                    },
                    icon: const Icon(Icons.home),
                    label: Text(AppLocalizations.of(context).dzikirBackToPrograms),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: 200,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      // Repeat same program
                      ref.read(dzkirProgressProvider.notifier).endSession();
                      ref.read(dzkirViewStateProvider.notifier).state =
                          DzkirViewState.programs;
                      // Would need to pass program to repeat
                    },
                    icon: const Icon(Icons.repeat),
                    label: Text(AppLocalizations.of(context).dzikirRepeat),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    if (minutes > 0) {
      return '${minutes}m ${seconds}s';
    }
    return '${seconds}s';
  }
}
