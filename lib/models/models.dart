import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';
part 'models.g.dart';

@freezed
abstract class Competitor with _$Competitor {
  const factory Competitor({
    required String id,
    required String name,
    String? rank,
  }) = _Competitor;

  factory Competitor.fromJson(Map<String, dynamic> json) =>
      _$CompetitorFromJson(json);
}

@freezed
abstract class Team with _$Team {
  const factory Team({
    required String id,
    required String name,
    required List<Competitor> roster,
  }) = _Team;

  factory Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);
}

enum MatchStatus { pending, inProgress, completed }

enum MatchType { sparring, combatSparring }

@freezed
abstract class Match with _$Match {
  const factory Match({
    required String id,
    String? team1Id,
    String? team2Id,
    @Default([]) List<Competitor> team1ActiveMembers,
    @Default([]) List<Competitor> team2ActiveMembers,
    @Default(0) int team1Score,
    @Default(0) int team2Score,
    @Default({}) Map<int, int> team1RoundScores,
    @Default({}) Map<int, int> team2RoundScores,
    @Default(MatchStatus.pending) MatchStatus status,
    String? winnerId,
    @Default(1) int currentRound,
    @Default(MatchType.sparring) MatchType type,
    @Default(1) int tournamentRound,
    @Default(0) int bracketIndex,
  }) = _Match;

  factory Match.fromJson(Map<String, dynamic> json) => _$MatchFromJson(json);
}
