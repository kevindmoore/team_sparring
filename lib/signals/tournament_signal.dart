import 'package:signals/signals_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';
import '../services/storage_service.dart';

final uuid = Uuid();

// State
final teamsSignal = listSignal<Team>([]);
final matchesSignal = listSignal<Match>([]);
final activeMatchIdSignal = signal<String?>(null);

final activeMatchSignal = computed(() {
  final id = activeMatchIdSignal.value;
  if (id == null) return null;
  return matchesSignal.value.firstWhere(
    (m) => m.id == id,
    orElse: () => throw Exception('Match not found'),
  );
});

// Persistence Effects
void _setupPersistence() {
  effect(() {
    StorageService.saveTeams(teamsSignal.value);
  });
  effect(() {
    StorageService.saveMatches(matchesSignal.value);
  });
}

Future<void> initTournament() async {
  final loadedTeams = await StorageService.loadTeams();
  final loadedMatches = await StorageService.loadMatches();

  batch(() {
    teamsSignal.value = loadedTeams;
    matchesSignal.value = loadedMatches;
  });

  _setupPersistence();
}

// Actions
void addTeam(String name, List<Competitor> roster) {
  final newTeam = Team(id: uuid.v4(), name: name, roster: roster);
  teamsSignal.add(newTeam);
}

void updateTeam(Team updatedTeam) {
  teamsSignal.value = teamsSignal.value.map((t) {
    if (t.id == updatedTeam.id) {
      return updatedTeam;
    }
    return t;
  }).toList();
}

void resetTournament() {
  batch(() {
    teamsSignal.value = [];
    matchesSignal.value = [];
    activeMatchIdSignal.value = null;
  });
  StorageService.clearData();
}

const String byeId = 'BYE';

void generateBrackets() {
  final teams = teamsSignal.value;
  if (teams.length < 2) {
    return;
  }

  // Clear active match to avoid stale references
  activeMatchIdSignal.value = null;

  final newMatches = <Match>[];

  // Calculate next power of 2
  int powerOf2 = 2;
  while (powerOf2 < teams.length) {
    powerOf2 *= 2;
  }

  for (final type in MatchType.values) {
    // Calculate number of rounds
    int numRounds = 0;
    int p = powerOf2;
    while (p > 1) {
      p ~/= 2;
      numRounds++;
    }

    int matchCount = powerOf2 ~/ 2;

    for (var r = 1; r <= numRounds; r++) {
      for (var i = 0; i < matchCount; i++) {
        String? t1Id;
        String? t2Id;
        String? winnerId;
        var status = MatchStatus.pending;

        if (r == 1) {
          // Populate Round 1
          final numByes = powerOf2 - teams.length;
          final numFullMatches = matchCount - numByes;

          if (i < numFullMatches) {
            // Full match (Team vs Team)
            t1Id = teams[i * 2].id;
            t2Id = teams[i * 2 + 1].id;
          } else {
            // Bye match (Team vs Bye)
            // We have already used (numFullMatches * 2) teams
            final remainingTeamsStartIndex = numFullMatches * 2;
            final offset = i - numFullMatches;

            // Ensure we don't go out of bounds (though logic should prevent this)
            if (remainingTeamsStartIndex + offset < teams.length) {
              t1Id = teams[remainingTeamsStartIndex + offset].id;
            } else {
              // Should technically not happen if logic is correct, but safe fallback
              t1Id = byeId;
            }
            t2Id = byeId;
          }

          // Handle Byes immediately
          if (t1Id == byeId && t2Id == byeId) {
            winnerId = byeId;
            status = MatchStatus.completed;
          } else if (t2Id == byeId) {
            winnerId = t1Id;
            status = MatchStatus.completed;
          } else if (t1Id == byeId) {
            winnerId = t2Id;
            status = MatchStatus.completed;
          }
        }

        newMatches.add(
          Match(
            id: uuid.v4(),
            team1Id: t1Id,
            team2Id: t2Id,
            status: status,
            winnerId: winnerId,
            currentRound: 1,
            type: type,
            tournamentRound: r,
            bracketIndex: i,
          ),
        );
      }
      matchCount ~/= 2;
    }
  }

  // Replace all matches with new ones
  matchesSignal.value = newMatches;

  // Advance winners for auto-completed bye matches
  for (final match in newMatches) {
    if (match.status == MatchStatus.completed && match.winnerId != null) {
      _advanceWinner(match, match.winnerId!);
    }
  }
}

void setActiveMatch(String matchId) {
  activeMatchIdSignal.value = matchId;
}

void updateMatchActiveMembers(
  String matchId,
  List<Competitor> team1Members,
  List<Competitor> team2Members,
) {
  matchesSignal.value = matchesSignal.value.map((m) {
    if (m.id == matchId) {
      return m.copyWith(
        team1ActiveMembers: team1Members,
        team2ActiveMembers: team2Members,
      );
    }
    return m;
  }).toList();
}

void updateMatchScore(
  String matchId,
  int team1Score,
  int team2Score,
  int round,
  int t1RoundScore,
  int t2RoundScore,
) {
  matchesSignal.value = matchesSignal.value.map((m) {
    if (m.id == matchId) {
      final t1Scores = Map<int, int>.from(m.team1RoundScores);
      final t2Scores = Map<int, int>.from(m.team2RoundScores);
      t1Scores[round] = t1RoundScore;
      t2Scores[round] = t2RoundScore;

      final totalT1Score = t1Scores.values.fold(0, (sum, score) => sum + score);
      final totalT2Score = t2Scores.values.fold(0, (sum, score) => sum + score);

      return m.copyWith(
        team1Score: totalT1Score,
        team2Score: totalT2Score,
        team1RoundScores: t1Scores,
        team2RoundScores: t2Scores,
      );
    }
    return m;
  }).toList();
}

void completeMatch(String matchId, String winnerId) {
  Match? completedMatch;
  matchesSignal.value = matchesSignal.value.map((m) {
    if (m.id == matchId) {
      completedMatch = m.copyWith(
        status: MatchStatus.completed,
        winnerId: winnerId,
      );
      return completedMatch!;
    }
    return m;
  }).toList();

  if (completedMatch != null) {
    _advanceWinner(completedMatch!, winnerId);
  }
}

void nextRound(String matchId) {
  matchesSignal.value = matchesSignal.value.map((m) {
    if (m.id == matchId) {
      return m.copyWith(currentRound: m.currentRound + 1);
    }
    return m;
  }).toList();
}

void _advanceWinner(Match match, String winnerId) {
  final nextRound = match.tournamentRound + 1;
  final nextIndex = match.bracketIndex ~/ 2;
  final isTeam1Slot = match.bracketIndex % 2 == 0;

  // Find next match
  final nextMatchIndex = matchesSignal.value.indexWhere(
    (m) =>
        m.type == match.type &&
        m.tournamentRound == nextRound &&
        m.bracketIndex == nextIndex,
  );

  if (nextMatchIndex != -1) {
    var nextMatch = matchesSignal.value[nextMatchIndex];

    // Update the slot
    if (isTeam1Slot) {
      nextMatch = nextMatch.copyWith(team1Id: winnerId);
    } else {
      nextMatch = nextMatch.copyWith(team2Id: winnerId);
    }

    // Check if this match is now ready or auto-complete if opponent is BYE
    if (nextMatch.team1Id != null && nextMatch.team2Id != null) {
      if (nextMatch.team1Id == byeId && nextMatch.team2Id == byeId) {
        nextMatch = nextMatch.copyWith(
          status: MatchStatus.completed,
          winnerId: byeId,
        );
      } else if (nextMatch.team2Id == byeId) {
        nextMatch = nextMatch.copyWith(
          status: MatchStatus.completed,
          winnerId: nextMatch.team1Id,
        );
      } else if (nextMatch.team1Id == byeId) {
        nextMatch = nextMatch.copyWith(
          status: MatchStatus.completed,
          winnerId: nextMatch.team2Id,
        );
      }
    }

    // Update signal
    final updatedMatches = List<Match>.from(matchesSignal.value);
    updatedMatches[nextMatchIndex] = nextMatch;
    matchesSignal.value = updatedMatches;

    // If auto-completed, advance again
    if (nextMatch.status == MatchStatus.completed &&
        nextMatch.winnerId != null) {
      _advanceWinner(nextMatch, nextMatch.winnerId!);
    }
  }
}
