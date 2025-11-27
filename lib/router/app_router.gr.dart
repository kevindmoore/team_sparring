// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [BracketsScreen]
class BracketsRoute extends PageRouteInfo<void> {
  const BracketsRoute({List<PageRouteInfo>? children})
    : super(BracketsRoute.name, initialChildren: children);

  static const String name = 'BracketsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BracketsScreen();
    },
  );
}

/// generated route for
/// [ParticipantsScreen]
class ParticipantsRoute extends PageRouteInfo<void> {
  const ParticipantsRoute({List<PageRouteInfo>? children})
    : super(ParticipantsRoute.name, initialChildren: children);

  static const String name = 'ParticipantsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ParticipantsScreen();
    },
  );
}

/// generated route for
/// [ScoringScreen]
class ScoringRoute extends PageRouteInfo<ScoringRouteArgs> {
  ScoringRoute({
    Key? key,
    required String matchId,
    List<PageRouteInfo>? children,
  }) : super(
         ScoringRoute.name,
         args: ScoringRouteArgs(key: key, matchId: matchId),
         rawPathParams: {'matchId': matchId},
         initialChildren: children,
       );

  static const String name = 'ScoringRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ScoringRouteArgs>(
        orElse: () =>
            ScoringRouteArgs(matchId: pathParams.getString('matchId')),
      );
      return ScoringScreen(key: args.key, matchId: args.matchId);
    },
  );
}

class ScoringRouteArgs {
  const ScoringRouteArgs({this.key, required this.matchId});

  final Key? key;

  final String matchId;

  @override
  String toString() {
    return 'ScoringRouteArgs{key: $key, matchId: $matchId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ScoringRouteArgs) return false;
    return key == other.key && matchId == other.matchId;
  }

  @override
  int get hashCode => key.hashCode ^ matchId.hashCode;
}
