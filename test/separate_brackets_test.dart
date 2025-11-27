import 'package:flutter_test/flutter_test.dart';
import 'package:team_sparring/models/models.dart';
import 'package:team_sparring/signals/tournament_signal.dart';

void main() {
  test('Separate Brackets Logic', () {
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

    // 2. Generate Sparring Bracket
    generateBrackets();

    expect(matchesSignal.value.length, 1);
    expect(matchesSignal.value.first.type, MatchType.sparring);

    // 3. Generate Combat Bracket
    generateBrackets();

    // Should now have 2 matches: 1 Sparring, 1 Combat
    expect(matchesSignal.value.length, 2);
    expect(
      matchesSignal.value.where((m) => m.type == MatchType.sparring).length,
      1,
    );
    expect(
      matchesSignal.value
          .where((m) => m.type == MatchType.combatSparring)
          .length,
      1,
    );

    // 4. Regenerate Sparring Bracket
    // Should replace the Sparring match but keep the Combat match
    final oldSparringId = matchesSignal.value
        .firstWhere((m) => m.type == MatchType.sparring)
        .id;

    generateBrackets();

    expect(matchesSignal.value.length, 2);
    final newSparringMatch = matchesSignal.value.firstWhere(
      (m) => m.type == MatchType.sparring,
    );
    expect(newSparringMatch.id, isNot(oldSparringId));

    expect(
      matchesSignal.value
          .where((m) => m.type == MatchType.combatSparring)
          .length,
      1,
    );
  });
}
