import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:team_sparring/models/models.dart';
import 'package:team_sparring/screens/scoring_screen.dart';
import 'package:team_sparring/signals/tournament_signal.dart';
import 'package:auto_route/auto_route.dart';
import 'package:team_sparring/router/app_router.dart';

void main() {
  testWidgets('Match ends when max points reached', (tester) async {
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
    updateMatchActiveMembers(match.id, roster, roster);

    // 2. Pump Widget
    final router = AppRouter();
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router.config(
          deepLinkBuilder: (_) => DeepLink([ScoringRoute(matchId: match.id)]),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // 3. Add points to reach 4 (limit is 5)
    await tester.tap(find.text('+2 Points').first); // Team 1: 2
    await tester.pump();
    await tester.tap(find.text('+2 Points').first); // Team 1: 4
    await tester.pump();

    // Verify match still pending
    expect(activeMatchSignal.value!.status, MatchStatus.pending);
    expect(find.byType(ScoringScreen), findsOneWidget);

    // 4. Add points to reach 5 (limit is 5)
    await tester.tap(find.text('+1 Point').first); // Team 1: 5
    await tester.pump();
    await tester.pumpAndSettle(); // Allow navigation to complete

    // 5. Verify Match Ended
    // Match status should be completed
    expect(matchesSignal.value.first.status, MatchStatus.completed);

    // Should have popped back (ScoringScreen no longer in tree, or at least popped)
    // SnackBar might be gone after pumpAndSettle, so we rely on match status.
    // expect(find.text('Max points (5) reached! Match ended.'), findsOneWidget);
  });
}
