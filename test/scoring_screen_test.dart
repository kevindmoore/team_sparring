import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:team_sparring/models/models.dart';
import 'package:team_sparring/screens/scoring_screen.dart';
import 'package:team_sparring/signals/tournament_signal.dart';

void main() {
  group('ScoringScreen Widget Test', () {
    setUp(() {
      teamsSignal.value = [];
      matchesSignal.value = [];
      activeMatchIdSignal.value = null;
    });

    testWidgets('Manual Selection Flow', (tester) async {
      // 1. Setup Data
      final roster1 = List.generate(
        5,
        (i) => Competitor(id: 't1_c$i', name: 'T1_M$i'),
      );
      final roster2 = List.generate(
        5,
        (i) => Competitor(id: 't2_c$i', name: 'T2_M$i'),
      );

      addTeam('Team 1', roster1);
      addTeam('Team 2', roster2);
      generateBrackets();
      final matchId = matchesSignal.value.first.id;
      setActiveMatch(matchId);

      // 2. Pump Widget
      await tester.pumpWidget(
        MaterialApp(home: ScoringScreen(matchId: matchId)),
      );
      await tester.pumpAndSettle();

      // 3. Verify Initial State
      expect(find.text('Select 3 Competitors per Team'), findsOneWidget);
      expect(find.text('Start Match'), findsOneWidget);

      // Check Start Match is disabled
      final startButton = tester.widget<ElevatedButton>(
        find.widgetWithText(ElevatedButton, 'Start Match'),
      );
      expect(startButton.onPressed, isNull);

      // 4. Select Members
      // Select 3 from Team 1
      await tester.tap(find.text('T1_M0'));
      await tester.tap(find.text('T1_M1'));
      await tester.tap(find.text('T1_M2'));
      await tester.pump();

      // Start Match should still be disabled (Team 2 not selected)
      expect(
        tester
            .widget<ElevatedButton>(
              find.widgetWithText(ElevatedButton, 'Start Match'),
            )
            .onPressed,
        isNull,
      );

      // Select 3 from Team 2
      await tester.tap(find.text('T2_M0'));
      await tester.tap(find.text('T2_M1'));
      await tester.tap(find.text('T2_M2'));
      await tester.pump();

      // 5. Verify Start Match Enabled
      expect(
        tester
            .widget<ElevatedButton>(
              find.widgetWithText(ElevatedButton, 'Start Match'),
            )
            .onPressed,
        isNotNull,
      );

      // 6. Start Match
      await tester.scrollUntilVisible(find.text('Start Match'), 50);
      await tester.tap(find.text('Start Match'));
      await tester.pumpAndSettle();

      // 7. Verify UI Transition
      expect(find.text('Select 3 Competitors per Team'), findsNothing);
      expect(find.text('+1 Point'), findsWidgets); // Scoring UI visible

      // 8. Verify Signal Update
      final match = matchesSignal.value.first;
      expect(match.team1ActiveMembers.length, 3);
      expect(match.team2ActiveMembers.length, 3);
    });
  });
}
