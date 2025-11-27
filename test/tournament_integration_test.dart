import 'package:flutter_test/flutter_test.dart';
import 'package:team_sparring/models/models.dart';
import 'package:team_sparring/signals/tournament_signal.dart';

void main() {
  setUp(() {
    // Reset signals
    teamsSignal.value = [];
    matchesSignal.value = [];
    activeMatchIdSignal.value = null;
  });

  test('Tournament Flow Integration Test', () {
    // 1. Add Teams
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

    expect(teamsSignal.value.length, 2);
    expect(teamsSignal.value[0].roster.length, 5);

    // 2. Generate Bracket
    generateBrackets();
    expect(matchesSignal.value.length, 1);
    final matchId = matchesSignal.value[0].id;
    expect(matchesSignal.value[0].status, MatchStatus.pending);

    // 3. Select Active Competitors
    final t1Active = roster1.take(3).toList();
    final t2Active = roster2.take(3).toList();
    updateMatchActiveMembers(matchId, t1Active, t2Active);

    var match = matchesSignal.value[0];
    expect(match.team1ActiveMembers.length, 3);
    expect(match.team2ActiveMembers.length, 3);

    // 4. Score Match (Round 1)
    // Team 1 scores 5, Team 2 scores 3
    updateMatchScore(matchId, 5, 3, 1, 5, 3);

    match = matchesSignal.value[0];
    expect(match.team1Score, 5);
    expect(match.team2Score, 3);
    expect(match.team1RoundScores[1], 5);

    // Score Match (Round 2)
    // Team 1 scores 2 more (total 7), Team 2 scores 4 more (total 7)
    updateMatchScore(matchId, 7, 7, 2, 7, 7);

    match = matchesSignal.value[0];
    expect(match.team1Score, 7);
    expect(match.team2Score, 7);
    expect(match.team1RoundScores[2], 7);

    // 5. Complete Match
    // Team 1 wins
    completeMatch(matchId, teamsSignal.value[0].id);

    match = matchesSignal.value[0];
    expect(match.status, MatchStatus.completed);
    expect(match.winnerId, teamsSignal.value[0].id);
  });
}
