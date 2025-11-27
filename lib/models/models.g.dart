// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Competitor _$CompetitorFromJson(Map<String, dynamic> json) => _Competitor(
  id: json['id'] as String,
  name: json['name'] as String,
  rank: json['rank'] as String?,
);

Map<String, dynamic> _$CompetitorToJson(_Competitor instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'rank': instance.rank,
    };

_Team _$TeamFromJson(Map<String, dynamic> json) => _Team(
  id: json['id'] as String,
  name: json['name'] as String,
  roster: (json['roster'] as List<dynamic>)
      .map((e) => Competitor.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TeamToJson(_Team instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'roster': instance.roster,
};

_Match _$MatchFromJson(Map<String, dynamic> json) => _Match(
  id: json['id'] as String,
  team1Id: json['team1Id'] as String?,
  team2Id: json['team2Id'] as String?,
  team1ActiveMembers:
      (json['team1ActiveMembers'] as List<dynamic>?)
          ?.map((e) => Competitor.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  team2ActiveMembers:
      (json['team2ActiveMembers'] as List<dynamic>?)
          ?.map((e) => Competitor.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  team1Score: (json['team1Score'] as num?)?.toInt() ?? 0,
  team2Score: (json['team2Score'] as num?)?.toInt() ?? 0,
  team1RoundScores:
      (json['team1RoundScores'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(int.parse(k), (e as num).toInt()),
      ) ??
      const {},
  team2RoundScores:
      (json['team2RoundScores'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(int.parse(k), (e as num).toInt()),
      ) ??
      const {},
  status:
      $enumDecodeNullable(_$MatchStatusEnumMap, json['status']) ??
      MatchStatus.pending,
  winnerId: json['winnerId'] as String?,
  currentRound: (json['currentRound'] as num?)?.toInt() ?? 1,
  type:
      $enumDecodeNullable(_$MatchTypeEnumMap, json['type']) ??
      MatchType.sparring,
  tournamentRound: (json['tournamentRound'] as num?)?.toInt() ?? 1,
  bracketIndex: (json['bracketIndex'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$MatchToJson(_Match instance) => <String, dynamic>{
  'id': instance.id,
  'team1Id': instance.team1Id,
  'team2Id': instance.team2Id,
  'team1ActiveMembers': instance.team1ActiveMembers,
  'team2ActiveMembers': instance.team2ActiveMembers,
  'team1Score': instance.team1Score,
  'team2Score': instance.team2Score,
  'team1RoundScores': instance.team1RoundScores.map(
    (k, e) => MapEntry(k.toString(), e),
  ),
  'team2RoundScores': instance.team2RoundScores.map(
    (k, e) => MapEntry(k.toString(), e),
  ),
  'status': _$MatchStatusEnumMap[instance.status]!,
  'winnerId': instance.winnerId,
  'currentRound': instance.currentRound,
  'type': _$MatchTypeEnumMap[instance.type]!,
  'tournamentRound': instance.tournamentRound,
  'bracketIndex': instance.bracketIndex,
};

const _$MatchStatusEnumMap = {
  MatchStatus.pending: 'pending',
  MatchStatus.inProgress: 'inProgress',
  MatchStatus.completed: 'completed',
};

const _$MatchTypeEnumMap = {
  MatchType.sparring: 'sparring',
  MatchType.combatSparring: 'combatSparring',
};
