import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ayosalat/core/providers/dzikir_provider.dart';
import 'package:ayosalat/data/models/dzikir.dart';
import 'package:ayosalat/features/dzikir/presentation/dzikir_screen.dart';

/// Helper: build the DzkirScreen inside a ProviderScope
Widget buildDzkirScreen({List<Override> overrides = const []}) {
  return ProviderScope(
    overrides: overrides,
    child: const MaterialApp(
      home: DzkirScreen(),
    ),
  );
}

void main() {
  group('DzkirScreen — program selection', () {
    testWidgets('shows both preset programs on program list', (tester) async {
      await tester.pumpWidget(buildDzkirScreen());
      await tester.pump();

      expect(find.text('Tasbeeh Program'), findsOneWidget);
      expect(find.text('Salat Tasbiah Program'), findsOneWidget);
    });

    testWidgets('Start Program button starts the session', (tester) async {
      await tester.pumpWidget(buildDzkirScreen());
      await tester.pump();

      // Tap the first "Start Program" button
      final startButtons = find.text('Start Program');
      expect(startButtons, findsWidgets);
      await tester.tap(startButtons.first);
      await tester.pump();

      // Counter screen should be visible
      expect(find.text('Dzikir Counter'), findsOneWidget);
    });
  });

  group('DzkirScreen — counter view', () {
    List<Override> activeSessionOverrides() {
      final miniProgram = DzkirProgram(
        id: 'test_program',
        name: 'Mini Program',
        description: '3 × Subhanallah',
        phrases: [
          DzkirPhrase(
            id: 'test_phrase_1',
            text: 'Subhanallah',
            arabicText: 'سبحان الله',
            count: 3,
            order: 1,
          ),
        ],
        totalCount: 3,
        createdAt: DateTime(2026),
        isPreset: false,
      );

      return [
        dzkirProgressProvider.overrideWith(
          (ref) {
            final notifier = DzkirProgressNotifier();
            notifier.startSession(miniProgram);
            return notifier;
          },
        ),
        dzkirViewStateProvider.overrideWith(
          (ref) => DzkirViewState.active,
        ),
      ];
    }

    testWidgets('counter shows current count and total', (tester) async {
      await tester.pumpWidget(buildDzkirScreen(
        overrides: activeSessionOverrides(),
      ));
      await tester.pump();

      // Counter view title
      expect(find.text('Dzikir Counter'), findsOneWidget);
      // Phrase text
      expect(find.text('Subhanallah'), findsOneWidget);
      // Count display starts at 0 / 3
      expect(find.text('0'), findsOneWidget);
      expect(find.text('/ 3'), findsOneWidget);
    });

    testWidgets('tapping + increments counter', (tester) async {
      await tester.pumpWidget(buildDzkirScreen(
        overrides: activeSessionOverrides(),
      ));
      await tester.pump();

      // Initial count is 0
      expect(find.text('0'), findsOneWidget);

      // Tap the FAB (increment button)
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();

      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('completing all counts transitions to completion screen',
        (tester) async {
      await tester.pumpWidget(buildDzkirScreen(
        overrides: activeSessionOverrides(),
      ));
      await tester.pump();

      // Tap 3 times to complete the single phrase
      for (var i = 0; i < 3; i++) {
        await tester.tap(find.byIcon(Icons.add));
        await tester.pump();
      }

      // Completion screen should now be visible
      expect(find.text('Dzikir Complete'), findsOneWidget);
      expect(find.text('Excellent!'), findsOneWidget);
    });

    testWidgets('Reset button dialog appears and resets count', (tester) async {
      await tester.pumpWidget(buildDzkirScreen(
        overrides: activeSessionOverrides(),
      ));
      await tester.pump();

      // Increment once first
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);

      // Scroll to and tap Reset
      final resetButton = find.widgetWithText(TextButton, 'Reset');
      await tester.ensureVisible(resetButton);
      await tester.pumpAndSettle();
      await tester.tap(resetButton);
      await tester.pumpAndSettle();

      // Confirmation dialog
      expect(find.text('Reset Phrase?'), findsOneWidget);
      await tester.tap(find.text('Reset').last);
      await tester.pump();

      // Count back to 0
      expect(find.text('0'), findsOneWidget);
    });
  });

  group('DzkirScreen — completion view', () {
    testWidgets('Back to Programs navigates back to program list', (tester) async {
      // Build with a completed session
      final miniProgram = DzkirProgram(
        id: 'cp_test',
        name: 'Mini',
        description: 'test',
        phrases: [
          DzkirPhrase(
            id: 'cp_p1',
            text: 'Test',
            arabicText: 'تست',
            count: 1,
            order: 1,
          ),
        ],
        totalCount: 1,
        createdAt: DateTime(2026),
        isPreset: false,
      );

      await tester.pumpWidget(ProviderScope(
        overrides: [
          dzkirProgressProvider.overrideWith(
            (ref) {
              final notifier = DzkirProgressNotifier();
              notifier.startSession(miniProgram);
              return notifier;
            },
          ),
          dzkirViewStateProvider.overrideWith(
            (ref) => DzkirViewState.completed,
          ),
        ],
        child: const MaterialApp(home: DzkirScreen()),
      ));
      await tester.pump();

      expect(find.text('Dzikir Complete'), findsOneWidget);

      await tester.tap(find.text('Back to Programs'));
      await tester.pump();

      expect(find.text('Tasbeeh Program'), findsOneWidget);
    });
  });
}
