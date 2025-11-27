import 'package:flutter_test/flutter_test.dart';
import 'package:team_sparring/models/models.dart';
import 'package:team_sparring/signals/tournament_signal.dart';

void main() {
  group('Tournament Signal Tests', () {
    setUp(() {
      teamsSignal.value = [];
      matchesSignal.value = [];
      activeMatchIdSignal.value = null;
    });

    test('Add Team', () {
      final roster = [
        const Competitor(id: '1', name: 'A'),
        const Competitor(id: '2', name: 'B'),
        const Competitor(id: '3', name: 'C'),
      ];
      addTeam('Team 1', roster);
      expect(teamsSignal.value.length, 1);
      expect(teamsSignal.value.first.name, 'Team 1');
    });

    test('Generate Bracket', () {
      final roster = [
        const Competitor(id: '1', name: 'A'),
        const Competitor(id: '2', name: 'B'),
        const Competitor(id: '3', name: 'C'),
      ];
      addTeam('Team 1', roster);
      addTeam('Team 2', roster);

      generateBrackets();

      final sparringMatches = matchesSignal.value
          .where((m) => m.type == MatchType.sparring)
          .toList();
      expect(sparringMatches.length, 1);
      expect(sparringMatches.first.team1Id, isNotNull);
      expect(sparringMatches.first.team2Id, isNotNull);
      expect(sparringMatches.first.type, MatchType.sparring);
    });

    test('Generate Bracket with Combat Sparring', () {
      final roster = [
        const Competitor(id: '1', name: 'A'),
        const Competitor(id: '2', name: 'B'),
        const Competitor(id: '3', name: 'C'),
      ];
      addTeam('Team 1', roster);
      addTeam('Team 2', roster);

      generateBrackets();

      final combatMatches = matchesSignal.value
          .where((m) => m.type == MatchType.combatSparring)
          .toList();
      expect(combatMatches.length, 1);
      expect(combatMatches.first.type, MatchType.combatSparring);
    });

    test('Generate Bracket with Odd Teams (Bye)', () {
      final roster = [
        const Competitor(id: '1', name: 'A'),
        const Competitor(id: '2', name: 'B'),
        const Competitor(id: '3', name: 'C'),
      ];
      addTeam('Team 1', roster);
      addTeam('Team 2', roster);
      addTeam('Team 3', roster);

      generateBrackets();

      final sparringMatches = matchesSignal.value
          .where((m) => m.type == MatchType.sparring)
          .toList();
      // 3 teams -> 4 slots.
      // Round 1: 2 matches.
      // Round 2: 1 match.
      // Total 3 matches.
      expect(sparringMatches.length, 3);

      // Match 1: Team 1 vs Team 2 (Full Match)
      // With new logic: 3 teams, 1 bye.
      // numByes = 1. numFullMatches = 2 - 1 = 1.
      // Match 0: Full. Match 1: Bye.

      // Note: The order of matches in the list depends on generation order.
      // Round 1 matches come first.

      final round1Matches = sparringMatches
          .where((m) => m.tournamentRound == 1)
          .toList();
      expect(round1Matches.length, 2);

      // Match 1: Team 1 vs Team 2
      expect(round1Matches[0].team1Id, isNotNull);
      expect(round1Matches[0].team2Id, isNotNull);
      expect(round1Matches[0].team1Id, isNot(byeId));
      expect(round1Matches[0].team2Id, isNot(byeId));

      // Match 2: Team 3 vs Bye
      expect(round1Matches[1].team1Id, isNotNull);
      expect(round1Matches[1].team2Id, byeId);
      expect(round1Matches[1].status, MatchStatus.completed);
      expect(round1Matches[1].winnerId, round1Matches[1].team1Id);
    });

    test('Update Score', () {
      final roster = [
        const Competitor(id: '1', name: 'A'),
        const Competitor(id: '2', name: 'B'),
        const Competitor(id: '3', name: 'C'),
      ];
      addTeam('Team 1', roster);
      addTeam('Team 2', roster);
      generateBrackets();

      final match = matchesSignal.value.first;
      updateMatchScore(match.id, 10, 5, 1, 10, 5);

      final updatedMatch = matchesSignal.value.first;
      expect(updatedMatch.team1Score, 10);
      expect(updatedMatch.team2Score, 5);
      expect(updatedMatch.team1RoundScores[1], 10);
    });
  });
}
