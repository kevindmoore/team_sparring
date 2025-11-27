import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import '../screens/participants_screen.dart';
import '../screens/brackets_screen.dart';
import '../screens/scoring_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: ParticipantsRoute.page, initial: true),
    AutoRoute(page: BracketsRoute.page),
    AutoRoute(page: ScoringRoute.page, path: '/scoring/:matchId'),
  ];
}
