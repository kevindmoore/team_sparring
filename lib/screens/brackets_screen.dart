import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../models/models.dart';
import '../signals/tournament_signal.dart';
import '../router/app_router.dart';
import '../widgets/bracket_view.dart';
import '../services/csv_export_service.dart';

@RoutePage()
class BracketsScreen extends StatelessWidget {
  const BracketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final matches = matchesSignal.watch(context);
    final teams = teamsSignal.watch(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tournament Brackets'),
          actions: [
            IconButton(
              icon: const Icon(Icons.help_outline),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('How to use Brackets'),
                    content: const Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('1. Add Teams in the Participants tab.'),
                        SizedBox(height: 8),
                        Text(
                          '2. Tap "Generate Brackets" once you have 2+ teams.',
                        ),
                        SizedBox(height: 8),
                        Text('3. Tap on a match to score it.'),
                        SizedBox(height: 8),
                        Text('4. Winners automatically advance.'),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Got it'),
                      ),
                    ],
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: () {
                if (matches.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No matches to export')),
                  );
                  return;
                }
                CsvExportService.exportTournamentResults(matches, teams);
              },
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Sparring'),
              Tab(text: 'Combat Sparring'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildBracketTab(context, matches, teams, MatchType.sparring),
            _buildBracketTab(context, matches, teams, MatchType.combatSparring),
          ],
        ),
      ),
    );
  }

  Widget _buildBracketTab(
    BuildContext context,
    List<Match> matches,
    List<Team> teams,
    MatchType type,
  ) {
    final typeMatches = matches.where((m) => m.type == type).toList();

    if (typeMatches.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.emoji_events_outlined,
                size: 100,
                color: Colors.grey,
              ),
              const SizedBox(height: 24),
              Text(
                'Tournament Not Started',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Go to the Participants tab to add teams and generate a bracket.',
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  context.router.navigate(const ParticipantsRoute());
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
                icon: const Icon(Icons.groups),
                label: const Text('Go to Participants'),
              ),
            ],
          ),
        ),
      );
    }
    return BracketView(
      matches: typeMatches,
      teams: teams,
      onMatchTap: (match) {
        setActiveMatch(match.id);
        context.router.push(ScoringRoute(matchId: match.id));
      },
    );
  }
}
