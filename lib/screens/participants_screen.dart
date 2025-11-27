import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';
import '../signals/tournament_signal.dart';
import '../router/app_router.dart';

@RoutePage()
class ParticipantsScreen extends StatefulWidget {
  const ParticipantsScreen({super.key});

  @override
  State<ParticipantsScreen> createState() => _ParticipantsScreenState();
}

class _ParticipantsScreenState extends State<ParticipantsScreen> {
  final _uuid = const Uuid();

  void _showAddTeamDialog(BuildContext context, {Team? teamToEdit}) {
    final teamNameController = TextEditingController(text: teamToEdit?.name);
    final existingMembers = teamToEdit?.roster ?? [];
    final memberControllers = List.generate(
      5,
      (index) => TextEditingController(
        text: index < existingMembers.length ? existingMembers[index].name : '',
      ),
    ); // Default 5 slots

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(teamToEdit == null ? 'Add Team' : 'Edit Team'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: teamNameController,
                textCapitalization: TextCapitalization.sentences,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Team Name'),
              ),
              const SizedBox(height: 16),
              const Text('Members (Enter at least 3)'),
              ...List.generate(
                5,
                (index) => TextField(
                  controller: memberControllers[index],
                textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(labelText: 'Member ${index + 1}'),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final name = teamNameController.text;
              final members = memberControllers
                  .where((c) => c.text.isNotEmpty)
                  .map((c) => Competitor(id: _uuid.v4(), name: c.text))
                  .toList();

              if (name.isNotEmpty && members.length >= 3) {
                if (teamToEdit != null) {
                  // Preserve IDs for existing members if possible, or just replace roster?
                  // For simplicity, let's just replace the roster but we might want to keep IDs if we were tracking individual stats deeply.
                  // However, the prompt just says "edit the list of participants".
                  // If we re-generate IDs, it might break existing matches if the team is already in a match?
                  // But we are in the participants screen, presumably before tournament starts or we are editing names.
                  // If we are editing names of existing members, we should try to preserve IDs.

                  // Re-mapping logic:
                  final newRoster = <Competitor>[];
                  for (int i = 0; i < memberControllers.length; i++) {
                    final text = memberControllers[i].text;
                    if (text.isNotEmpty) {
                      if (i < existingMembers.length) {
                        newRoster.add(existingMembers[i].copyWith(name: text));
                      } else {
                        newRoster.add(Competitor(id: _uuid.v4(), name: text));
                      }
                    }
                  }

                  updateTeam(
                    teamToEdit.copyWith(name: name, roster: newRoster),
                  );
                } else {
                  addTeam(name, members);
                }
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Team name and at least 3 members required'),
                  ),
                );
              }
            },
            child: Text(teamToEdit == null ? 'Add' : 'Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final teams = teamsSignal.watch(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Participants'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: teams.isEmpty
                ? null
                : () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Reset Tournament?'),
                        content: const Text(
                          'Are you sure you want to reset all data? This cannot be undone.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              resetTournament();
                              Navigator.pop(context);
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.red,
                            ),
                            child: const Text('Reset'),
                          ),
                        ],
                      ),
                    );
                  },
          ),
        ],
      ),
      body: teams.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.groups_outlined,
                      size: 100,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Welcome to Team Sparring!',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: Colors.grey.shade700,
                            fontWeight: FontWeight.bold,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'To get started, add at least 2 teams.',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap the + button below to add your first team.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey.shade500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              itemCount: teams.length,
              itemBuilder: (context, index) {
                final team = teams[index];
                return ListTile(
                  title: Text(team.name),
                  subtitle: Text('${team.roster.length} members'),
                  trailing: const Icon(Icons.edit),
                  onTap: () => _showAddTeamDialog(context, teamToEdit: team),
                );
              },
            ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (teams.length >= 2) ...[
            FloatingActionButton(
              heroTag: 'add_mini',
              mini: true,
              onPressed: () => _showAddTeamDialog(context),
              tooltip: 'Add Team',
              child: const Icon(Icons.add),
            ),
            const SizedBox(height: 16),
            FloatingActionButton.extended(
              heroTag: 'generate',
              onPressed: () {
                generateBrackets();
                context.router.push(const BracketsRoute());
              },
              label: const Text('Generate Brackets'),
              icon: const Icon(Icons.play_arrow),
            ),
          ] else ...[
            FloatingActionButton(
              heroTag: 'add_large',
              onPressed: () => _showAddTeamDialog(context),
              tooltip: 'Add Team',
              child: const Icon(Icons.add),
            ),
            if (teams.isNotEmpty) ...[
              const SizedBox(height: 16),
              FloatingActionButton.extended(
                heroTag: 'generate_disabled',
                backgroundColor: Colors.grey.shade300,
                foregroundColor: Colors.grey.shade600,
                elevation: 0,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'You need at least 2 teams to generate a bracket.',
                      ),
                    ),
                  );
                },
                label: const Text('Add 1 More Team'),
                icon: const Icon(Icons.info_outline),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
