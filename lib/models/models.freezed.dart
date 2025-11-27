// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Competitor {

 String get id; String get name; String? get rank;
/// Create a copy of Competitor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompetitorCopyWith<Competitor> get copyWith => _$CompetitorCopyWithImpl<Competitor>(this as Competitor, _$identity);

  /// Serializes this Competitor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Competitor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.rank, rank) || other.rank == rank));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,rank);

@override
String toString() {
  return 'Competitor(id: $id, name: $name, rank: $rank)';
}


}

/// @nodoc
abstract mixin class $CompetitorCopyWith<$Res>  {
  factory $CompetitorCopyWith(Competitor value, $Res Function(Competitor) _then) = _$CompetitorCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? rank
});




}
/// @nodoc
class _$CompetitorCopyWithImpl<$Res>
    implements $CompetitorCopyWith<$Res> {
  _$CompetitorCopyWithImpl(this._self, this._then);

  final Competitor _self;
  final $Res Function(Competitor) _then;

/// Create a copy of Competitor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? rank = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,rank: freezed == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Competitor].
extension CompetitorPatterns on Competitor {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Competitor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Competitor() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Competitor value)  $default,){
final _that = this;
switch (_that) {
case _Competitor():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Competitor value)?  $default,){
final _that = this;
switch (_that) {
case _Competitor() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? rank)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Competitor() when $default != null:
return $default(_that.id,_that.name,_that.rank);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? rank)  $default,) {final _that = this;
switch (_that) {
case _Competitor():
return $default(_that.id,_that.name,_that.rank);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? rank)?  $default,) {final _that = this;
switch (_that) {
case _Competitor() when $default != null:
return $default(_that.id,_that.name,_that.rank);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Competitor implements Competitor {
  const _Competitor({required this.id, required this.name, this.rank});
  factory _Competitor.fromJson(Map<String, dynamic> json) => _$CompetitorFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? rank;

/// Create a copy of Competitor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompetitorCopyWith<_Competitor> get copyWith => __$CompetitorCopyWithImpl<_Competitor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompetitorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Competitor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.rank, rank) || other.rank == rank));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,rank);

@override
String toString() {
  return 'Competitor(id: $id, name: $name, rank: $rank)';
}


}

/// @nodoc
abstract mixin class _$CompetitorCopyWith<$Res> implements $CompetitorCopyWith<$Res> {
  factory _$CompetitorCopyWith(_Competitor value, $Res Function(_Competitor) _then) = __$CompetitorCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? rank
});




}
/// @nodoc
class __$CompetitorCopyWithImpl<$Res>
    implements _$CompetitorCopyWith<$Res> {
  __$CompetitorCopyWithImpl(this._self, this._then);

  final _Competitor _self;
  final $Res Function(_Competitor) _then;

/// Create a copy of Competitor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? rank = freezed,}) {
  return _then(_Competitor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,rank: freezed == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Team {

 String get id; String get name; List<Competitor> get roster;
/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamCopyWith<Team> get copyWith => _$TeamCopyWithImpl<Team>(this as Team, _$identity);

  /// Serializes this Team to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Team&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.roster, roster));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(roster));

@override
String toString() {
  return 'Team(id: $id, name: $name, roster: $roster)';
}


}

/// @nodoc
abstract mixin class $TeamCopyWith<$Res>  {
  factory $TeamCopyWith(Team value, $Res Function(Team) _then) = _$TeamCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<Competitor> roster
});




}
/// @nodoc
class _$TeamCopyWithImpl<$Res>
    implements $TeamCopyWith<$Res> {
  _$TeamCopyWithImpl(this._self, this._then);

  final Team _self;
  final $Res Function(Team) _then;

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? roster = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,roster: null == roster ? _self.roster : roster // ignore: cast_nullable_to_non_nullable
as List<Competitor>,
  ));
}

}


/// Adds pattern-matching-related methods to [Team].
extension TeamPatterns on Team {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Team value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Team value)  $default,){
final _that = this;
switch (_that) {
case _Team():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Team value)?  $default,){
final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<Competitor> roster)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that.id,_that.name,_that.roster);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<Competitor> roster)  $default,) {final _that = this;
switch (_that) {
case _Team():
return $default(_that.id,_that.name,_that.roster);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<Competitor> roster)?  $default,) {final _that = this;
switch (_that) {
case _Team() when $default != null:
return $default(_that.id,_that.name,_that.roster);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Team implements Team {
  const _Team({required this.id, required this.name, required final  List<Competitor> roster}): _roster = roster;
  factory _Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);

@override final  String id;
@override final  String name;
 final  List<Competitor> _roster;
@override List<Competitor> get roster {
  if (_roster is EqualUnmodifiableListView) return _roster;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roster);
}


/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamCopyWith<_Team> get copyWith => __$TeamCopyWithImpl<_Team>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Team&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._roster, _roster));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_roster));

@override
String toString() {
  return 'Team(id: $id, name: $name, roster: $roster)';
}


}

/// @nodoc
abstract mixin class _$TeamCopyWith<$Res> implements $TeamCopyWith<$Res> {
  factory _$TeamCopyWith(_Team value, $Res Function(_Team) _then) = __$TeamCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<Competitor> roster
});




}
/// @nodoc
class __$TeamCopyWithImpl<$Res>
    implements _$TeamCopyWith<$Res> {
  __$TeamCopyWithImpl(this._self, this._then);

  final _Team _self;
  final $Res Function(_Team) _then;

/// Create a copy of Team
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? roster = null,}) {
  return _then(_Team(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,roster: null == roster ? _self._roster : roster // ignore: cast_nullable_to_non_nullable
as List<Competitor>,
  ));
}


}


/// @nodoc
mixin _$Match {

 String get id; String? get team1Id; String? get team2Id; List<Competitor> get team1ActiveMembers; List<Competitor> get team2ActiveMembers; int get team1Score; int get team2Score; Map<int, int> get team1RoundScores; Map<int, int> get team2RoundScores; MatchStatus get status; String? get winnerId; int get currentRound; MatchType get type; int get tournamentRound; int get bracketIndex;
/// Create a copy of Match
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MatchCopyWith<Match> get copyWith => _$MatchCopyWithImpl<Match>(this as Match, _$identity);

  /// Serializes this Match to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Match&&(identical(other.id, id) || other.id == id)&&(identical(other.team1Id, team1Id) || other.team1Id == team1Id)&&(identical(other.team2Id, team2Id) || other.team2Id == team2Id)&&const DeepCollectionEquality().equals(other.team1ActiveMembers, team1ActiveMembers)&&const DeepCollectionEquality().equals(other.team2ActiveMembers, team2ActiveMembers)&&(identical(other.team1Score, team1Score) || other.team1Score == team1Score)&&(identical(other.team2Score, team2Score) || other.team2Score == team2Score)&&const DeepCollectionEquality().equals(other.team1RoundScores, team1RoundScores)&&const DeepCollectionEquality().equals(other.team2RoundScores, team2RoundScores)&&(identical(other.status, status) || other.status == status)&&(identical(other.winnerId, winnerId) || other.winnerId == winnerId)&&(identical(other.currentRound, currentRound) || other.currentRound == currentRound)&&(identical(other.type, type) || other.type == type)&&(identical(other.tournamentRound, tournamentRound) || other.tournamentRound == tournamentRound)&&(identical(other.bracketIndex, bracketIndex) || other.bracketIndex == bracketIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,team1Id,team2Id,const DeepCollectionEquality().hash(team1ActiveMembers),const DeepCollectionEquality().hash(team2ActiveMembers),team1Score,team2Score,const DeepCollectionEquality().hash(team1RoundScores),const DeepCollectionEquality().hash(team2RoundScores),status,winnerId,currentRound,type,tournamentRound,bracketIndex);

@override
String toString() {
  return 'Match(id: $id, team1Id: $team1Id, team2Id: $team2Id, team1ActiveMembers: $team1ActiveMembers, team2ActiveMembers: $team2ActiveMembers, team1Score: $team1Score, team2Score: $team2Score, team1RoundScores: $team1RoundScores, team2RoundScores: $team2RoundScores, status: $status, winnerId: $winnerId, currentRound: $currentRound, type: $type, tournamentRound: $tournamentRound, bracketIndex: $bracketIndex)';
}


}

/// @nodoc
abstract mixin class $MatchCopyWith<$Res>  {
  factory $MatchCopyWith(Match value, $Res Function(Match) _then) = _$MatchCopyWithImpl;
@useResult
$Res call({
 String id, String? team1Id, String? team2Id, List<Competitor> team1ActiveMembers, List<Competitor> team2ActiveMembers, int team1Score, int team2Score, Map<int, int> team1RoundScores, Map<int, int> team2RoundScores, MatchStatus status, String? winnerId, int currentRound, MatchType type, int tournamentRound, int bracketIndex
});




}
/// @nodoc
class _$MatchCopyWithImpl<$Res>
    implements $MatchCopyWith<$Res> {
  _$MatchCopyWithImpl(this._self, this._then);

  final Match _self;
  final $Res Function(Match) _then;

/// Create a copy of Match
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? team1Id = freezed,Object? team2Id = freezed,Object? team1ActiveMembers = null,Object? team2ActiveMembers = null,Object? team1Score = null,Object? team2Score = null,Object? team1RoundScores = null,Object? team2RoundScores = null,Object? status = null,Object? winnerId = freezed,Object? currentRound = null,Object? type = null,Object? tournamentRound = null,Object? bracketIndex = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,team1Id: freezed == team1Id ? _self.team1Id : team1Id // ignore: cast_nullable_to_non_nullable
as String?,team2Id: freezed == team2Id ? _self.team2Id : team2Id // ignore: cast_nullable_to_non_nullable
as String?,team1ActiveMembers: null == team1ActiveMembers ? _self.team1ActiveMembers : team1ActiveMembers // ignore: cast_nullable_to_non_nullable
as List<Competitor>,team2ActiveMembers: null == team2ActiveMembers ? _self.team2ActiveMembers : team2ActiveMembers // ignore: cast_nullable_to_non_nullable
as List<Competitor>,team1Score: null == team1Score ? _self.team1Score : team1Score // ignore: cast_nullable_to_non_nullable
as int,team2Score: null == team2Score ? _self.team2Score : team2Score // ignore: cast_nullable_to_non_nullable
as int,team1RoundScores: null == team1RoundScores ? _self.team1RoundScores : team1RoundScores // ignore: cast_nullable_to_non_nullable
as Map<int, int>,team2RoundScores: null == team2RoundScores ? _self.team2RoundScores : team2RoundScores // ignore: cast_nullable_to_non_nullable
as Map<int, int>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MatchStatus,winnerId: freezed == winnerId ? _self.winnerId : winnerId // ignore: cast_nullable_to_non_nullable
as String?,currentRound: null == currentRound ? _self.currentRound : currentRound // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MatchType,tournamentRound: null == tournamentRound ? _self.tournamentRound : tournamentRound // ignore: cast_nullable_to_non_nullable
as int,bracketIndex: null == bracketIndex ? _self.bracketIndex : bracketIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Match].
extension MatchPatterns on Match {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Match value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Match() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Match value)  $default,){
final _that = this;
switch (_that) {
case _Match():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Match value)?  $default,){
final _that = this;
switch (_that) {
case _Match() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? team1Id,  String? team2Id,  List<Competitor> team1ActiveMembers,  List<Competitor> team2ActiveMembers,  int team1Score,  int team2Score,  Map<int, int> team1RoundScores,  Map<int, int> team2RoundScores,  MatchStatus status,  String? winnerId,  int currentRound,  MatchType type,  int tournamentRound,  int bracketIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Match() when $default != null:
return $default(_that.id,_that.team1Id,_that.team2Id,_that.team1ActiveMembers,_that.team2ActiveMembers,_that.team1Score,_that.team2Score,_that.team1RoundScores,_that.team2RoundScores,_that.status,_that.winnerId,_that.currentRound,_that.type,_that.tournamentRound,_that.bracketIndex);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? team1Id,  String? team2Id,  List<Competitor> team1ActiveMembers,  List<Competitor> team2ActiveMembers,  int team1Score,  int team2Score,  Map<int, int> team1RoundScores,  Map<int, int> team2RoundScores,  MatchStatus status,  String? winnerId,  int currentRound,  MatchType type,  int tournamentRound,  int bracketIndex)  $default,) {final _that = this;
switch (_that) {
case _Match():
return $default(_that.id,_that.team1Id,_that.team2Id,_that.team1ActiveMembers,_that.team2ActiveMembers,_that.team1Score,_that.team2Score,_that.team1RoundScores,_that.team2RoundScores,_that.status,_that.winnerId,_that.currentRound,_that.type,_that.tournamentRound,_that.bracketIndex);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? team1Id,  String? team2Id,  List<Competitor> team1ActiveMembers,  List<Competitor> team2ActiveMembers,  int team1Score,  int team2Score,  Map<int, int> team1RoundScores,  Map<int, int> team2RoundScores,  MatchStatus status,  String? winnerId,  int currentRound,  MatchType type,  int tournamentRound,  int bracketIndex)?  $default,) {final _that = this;
switch (_that) {
case _Match() when $default != null:
return $default(_that.id,_that.team1Id,_that.team2Id,_that.team1ActiveMembers,_that.team2ActiveMembers,_that.team1Score,_that.team2Score,_that.team1RoundScores,_that.team2RoundScores,_that.status,_that.winnerId,_that.currentRound,_that.type,_that.tournamentRound,_that.bracketIndex);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Match implements Match {
  const _Match({required this.id, this.team1Id, this.team2Id, final  List<Competitor> team1ActiveMembers = const [], final  List<Competitor> team2ActiveMembers = const [], this.team1Score = 0, this.team2Score = 0, final  Map<int, int> team1RoundScores = const {}, final  Map<int, int> team2RoundScores = const {}, this.status = MatchStatus.pending, this.winnerId, this.currentRound = 1, this.type = MatchType.sparring, this.tournamentRound = 1, this.bracketIndex = 0}): _team1ActiveMembers = team1ActiveMembers,_team2ActiveMembers = team2ActiveMembers,_team1RoundScores = team1RoundScores,_team2RoundScores = team2RoundScores;
  factory _Match.fromJson(Map<String, dynamic> json) => _$MatchFromJson(json);

@override final  String id;
@override final  String? team1Id;
@override final  String? team2Id;
 final  List<Competitor> _team1ActiveMembers;
@override@JsonKey() List<Competitor> get team1ActiveMembers {
  if (_team1ActiveMembers is EqualUnmodifiableListView) return _team1ActiveMembers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_team1ActiveMembers);
}

 final  List<Competitor> _team2ActiveMembers;
@override@JsonKey() List<Competitor> get team2ActiveMembers {
  if (_team2ActiveMembers is EqualUnmodifiableListView) return _team2ActiveMembers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_team2ActiveMembers);
}

@override@JsonKey() final  int team1Score;
@override@JsonKey() final  int team2Score;
 final  Map<int, int> _team1RoundScores;
@override@JsonKey() Map<int, int> get team1RoundScores {
  if (_team1RoundScores is EqualUnmodifiableMapView) return _team1RoundScores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_team1RoundScores);
}

 final  Map<int, int> _team2RoundScores;
@override@JsonKey() Map<int, int> get team2RoundScores {
  if (_team2RoundScores is EqualUnmodifiableMapView) return _team2RoundScores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_team2RoundScores);
}

@override@JsonKey() final  MatchStatus status;
@override final  String? winnerId;
@override@JsonKey() final  int currentRound;
@override@JsonKey() final  MatchType type;
@override@JsonKey() final  int tournamentRound;
@override@JsonKey() final  int bracketIndex;

/// Create a copy of Match
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MatchCopyWith<_Match> get copyWith => __$MatchCopyWithImpl<_Match>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MatchToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Match&&(identical(other.id, id) || other.id == id)&&(identical(other.team1Id, team1Id) || other.team1Id == team1Id)&&(identical(other.team2Id, team2Id) || other.team2Id == team2Id)&&const DeepCollectionEquality().equals(other._team1ActiveMembers, _team1ActiveMembers)&&const DeepCollectionEquality().equals(other._team2ActiveMembers, _team2ActiveMembers)&&(identical(other.team1Score, team1Score) || other.team1Score == team1Score)&&(identical(other.team2Score, team2Score) || other.team2Score == team2Score)&&const DeepCollectionEquality().equals(other._team1RoundScores, _team1RoundScores)&&const DeepCollectionEquality().equals(other._team2RoundScores, _team2RoundScores)&&(identical(other.status, status) || other.status == status)&&(identical(other.winnerId, winnerId) || other.winnerId == winnerId)&&(identical(other.currentRound, currentRound) || other.currentRound == currentRound)&&(identical(other.type, type) || other.type == type)&&(identical(other.tournamentRound, tournamentRound) || other.tournamentRound == tournamentRound)&&(identical(other.bracketIndex, bracketIndex) || other.bracketIndex == bracketIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,team1Id,team2Id,const DeepCollectionEquality().hash(_team1ActiveMembers),const DeepCollectionEquality().hash(_team2ActiveMembers),team1Score,team2Score,const DeepCollectionEquality().hash(_team1RoundScores),const DeepCollectionEquality().hash(_team2RoundScores),status,winnerId,currentRound,type,tournamentRound,bracketIndex);

@override
String toString() {
  return 'Match(id: $id, team1Id: $team1Id, team2Id: $team2Id, team1ActiveMembers: $team1ActiveMembers, team2ActiveMembers: $team2ActiveMembers, team1Score: $team1Score, team2Score: $team2Score, team1RoundScores: $team1RoundScores, team2RoundScores: $team2RoundScores, status: $status, winnerId: $winnerId, currentRound: $currentRound, type: $type, tournamentRound: $tournamentRound, bracketIndex: $bracketIndex)';
}


}

/// @nodoc
abstract mixin class _$MatchCopyWith<$Res> implements $MatchCopyWith<$Res> {
  factory _$MatchCopyWith(_Match value, $Res Function(_Match) _then) = __$MatchCopyWithImpl;
@override @useResult
$Res call({
 String id, String? team1Id, String? team2Id, List<Competitor> team1ActiveMembers, List<Competitor> team2ActiveMembers, int team1Score, int team2Score, Map<int, int> team1RoundScores, Map<int, int> team2RoundScores, MatchStatus status, String? winnerId, int currentRound, MatchType type, int tournamentRound, int bracketIndex
});




}
/// @nodoc
class __$MatchCopyWithImpl<$Res>
    implements _$MatchCopyWith<$Res> {
  __$MatchCopyWithImpl(this._self, this._then);

  final _Match _self;
  final $Res Function(_Match) _then;

/// Create a copy of Match
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? team1Id = freezed,Object? team2Id = freezed,Object? team1ActiveMembers = null,Object? team2ActiveMembers = null,Object? team1Score = null,Object? team2Score = null,Object? team1RoundScores = null,Object? team2RoundScores = null,Object? status = null,Object? winnerId = freezed,Object? currentRound = null,Object? type = null,Object? tournamentRound = null,Object? bracketIndex = null,}) {
  return _then(_Match(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,team1Id: freezed == team1Id ? _self.team1Id : team1Id // ignore: cast_nullable_to_non_nullable
as String?,team2Id: freezed == team2Id ? _self.team2Id : team2Id // ignore: cast_nullable_to_non_nullable
as String?,team1ActiveMembers: null == team1ActiveMembers ? _self._team1ActiveMembers : team1ActiveMembers // ignore: cast_nullable_to_non_nullable
as List<Competitor>,team2ActiveMembers: null == team2ActiveMembers ? _self._team2ActiveMembers : team2ActiveMembers // ignore: cast_nullable_to_non_nullable
as List<Competitor>,team1Score: null == team1Score ? _self.team1Score : team1Score // ignore: cast_nullable_to_non_nullable
as int,team2Score: null == team2Score ? _self.team2Score : team2Score // ignore: cast_nullable_to_non_nullable
as int,team1RoundScores: null == team1RoundScores ? _self._team1RoundScores : team1RoundScores // ignore: cast_nullable_to_non_nullable
as Map<int, int>,team2RoundScores: null == team2RoundScores ? _self._team2RoundScores : team2RoundScores // ignore: cast_nullable_to_non_nullable
as Map<int, int>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MatchStatus,winnerId: freezed == winnerId ? _self.winnerId : winnerId // ignore: cast_nullable_to_non_nullable
as String?,currentRound: null == currentRound ? _self.currentRound : currentRound // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MatchType,tournamentRound: null == tournamentRound ? _self.tournamentRound : tournamentRound // ignore: cast_nullable_to_non_nullable
as int,bracketIndex: null == bracketIndex ? _self.bracketIndex : bracketIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
