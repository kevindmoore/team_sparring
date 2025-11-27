import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:team_sparring/models/models.dart';
import 'package:team_sparring/signals/tournament_signal.dart';
import 'package:auto_route/auto_route.dart';
import 'package:team_sparring/router/app_router.dart';

void main() {
  testWidgets('Timer End Logic disables buttons and shows banner', (
    tester,
  ) async {
    // Reset signals
    teamsSignal.value = [];
    matchesSignal.value = [];
    activeMatchIdSignal.value = null;

    // 1. Setup Data
    final roster = [
      const Competitor(id: '1', name: 'A'),
      const Competitor(id: '2', name: 'B'),
      const Competitor(id: '3', name: 'C'),
    ];
    addTeam('Team 1', roster);
    addTeam('Team 2', roster);
    generateBrackets();

    final match = matchesSignal.value.first;
    setActiveMatch(match.id);

    // Select members
    updateMatchActiveMembers(match.id, roster, roster);

    // 2. Pump Widget with AutoRouter
    // We need a proper router setup for AutoRouter.of(context) to work
    final router = AppRouter();

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router.config(
          deepLinkBuilder: (_) => DeepLink([ScoringRoute(matchId: match.id)]),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // 3. Verify Initial State
    expect(find.text('MATCH TIME ENDED'), findsNothing);
    // Buttons should be enabled (we can't easily check enabled state of ElevatedButton without tapping or checking widget properties, but we can check if tap works)

    // 4. Start Timer and Fast Forward
    await tester.tap(find.byIcon(Icons.play_arrow));
    await tester.pump(); // Start timer

    // Fast forward 90 seconds + 1
    await tester.pump(const Duration(seconds: 91));
    await tester.pump(); // Process timer callback

    // 5. Verify End State
    expect(find.text('MATCH TIME ENDED'), findsOneWidget);

    // 6. Verify Buttons Disabled
    // Tapping +1 Point should NOT update score
    final scoreBefore = activeMatchSignal.value!.team1Score;
    await tester.tap(find.text('+1 Point').first);
    await tester.pump();

    expect(activeMatchSignal.value!.team1Score, scoreBefore);

    // 7. Verify End Match Button still works
    await tester.scrollUntilVisible(find.text('End Match'), 100);
    await tester.tap(find.text('End Match'));
    await tester.pump();

    expect(matchesSignal.value.first.status, MatchStatus.completed);
  });
}
