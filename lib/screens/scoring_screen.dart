import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../models/models.dart';
import '../signals/tournament_signal.dart';

@RoutePage()
class ScoringScreen extends StatefulWidget {
  final String matchId;
  const ScoringScreen({super.key, @PathParam('matchId') required this.matchId});

  @override
  State<ScoringScreen> createState() => _ScoringScreenState();
}

class _ScoringScreenState extends State<ScoringScreen> {
  // Timer State
  final _timeLeft = signal(90); // 90 seconds
  final _isRunning = signal(false);
  Timer? _timer;
  bool _isMatchEnded = false;
  String _matchEndMessage = '';

  // Selection State
  final Set<String> _selectedTeam1MemberIds = {};
  final Set<String> _selectedTeam2MemberIds = {};

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggleTimer() {
    if (_isMatchEnded) return; // Cannot toggle if ended

    if (_isRunning.value) {
      _timer?.cancel();
      _isRunning.value = false;
    } else {
      _isRunning.value = true;
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_timeLeft.value > 0) {
          _timeLeft.value--;
        } else {
          _timer?.cancel();
          _isRunning.value = false;
          if (mounted) {
            setState(() {
              _isMatchEnded = true;
              _matchEndMessage = 'MATCH TIME ENDED';
            });
          }
        }
      });
    }
  }

  void _resetTimer() {
    _timer?.cancel();
    _isRunning.value = false;
    _timeLeft.value = 90;
    setState(() {
      _isMatchEnded = false;
      _matchEndMessage = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final match = activeMatchSignal.watch(context);
    final teams = teamsSignal.watch(context);

    if (match == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Scoring')),
        body: const Center(child: Text('Match not found')),
      );
    }

    final team1 = teams.firstWhere((t) => t.id == match.team1Id);
    final team2 = match.team2Id != null
        ? teams.firstWhere((t) => t.id == match.team2Id)
        : null;

    if (team2 == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Match Details')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${team1.name} has a BYE',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              const Text('Winner: Automatically Advanced'),
            ],
          ),
        ),
      );
    }

    // Helpers
    void addPoints(int points, bool isTeam1) {
      if (_isMatchEnded) return;

      final currentRound = match.currentRound;

      // Calculate new totals
      final newT1Total = isTeam1 ? match.team1Score + points : match.team1Score;
      final newT2Total = !isTeam1
          ? match.team2Score + points
          : match.team2Score;

      // Calculate new round scores
      final t1RoundScore =
          (match.team1RoundScores[currentRound] ?? 0) + (isTeam1 ? points : 0);
      final t2RoundScore =
          (match.team2RoundScores[currentRound] ?? 0) + (!isTeam1 ? points : 0);

      updateMatchScore(
        match.id,
        newT1Total,
        newT2Total,
        currentRound,
        t1RoundScore,
        t2RoundScore,
      );

      // Check for max points
      final maxPoints = match.type == MatchType.combatSparring ? 10 : 5;
      if (t1RoundScore >= maxPoints || t2RoundScore >= maxPoints) {
        _timer?.cancel();
        _isRunning.value = false;

        // Don't complete match here, just end round
        // final winnerId = newT1Total > newT2Total ? team1.id : team2.id;
        // completeMatch(match.id, winnerId);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Max points ($maxPoints) reached! Match ended.'),
              backgroundColor: Colors.green,
            ),
          );
          setState(() {
            _isMatchEnded = true;
            _matchEndMessage = 'Round Points Reached';
          });
        }
      }
    }

    bool canStartMatch() {
      return _selectedTeam1MemberIds.length >= 3 &&
          _selectedTeam2MemberIds.length >= 3;
    }

    void startMatch() {
      if (!canStartMatch()) return;

      final t1Members = team1.roster
          .where((m) => _selectedTeam1MemberIds.contains(m.id))
          .toList();
      final t2Members = team2.roster
          .where((m) => _selectedTeam2MemberIds.contains(m.id))
          .toList();

      updateMatchActiveMembers(match.id, t1Members, t2Members);
      _toggleTimer();
    }

    void _showScoreCorrectionDialog(
      BuildContext context,
      Match match,
      bool isTeam1,
      int currentScore,
    ) {
      final controller = TextEditingController(text: currentScore.toString());
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Correct Score for ${isTeam1 ? team1.name : team2.name}'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Round Score',
              helperText: 'Enter the correct score for this round',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final newScore = int.tryParse(controller.text);
                if (newScore != null && newScore >= 0) {
                  // Calculate difference to update total
                  final diff = newScore - currentScore;

                  // Update total
                  final newTotal = isTeam1
                      ? match.team1Score + diff
                      : match.team2Score + diff;

                  updateMatchScore(
                    match.id,
                    isTeam1 ? newTotal : match.team1Score,
                    !isTeam1 ? newTotal : match.team2Score,
                    match.currentRound,
                    isTeam1
                        ? newScore
                        : (match.team1RoundScores[match.currentRound] ?? 0),
                    !isTeam1
                        ? newScore
                        : (match.team2RoundScores[match.currentRound] ?? 0),
                  );
                  Navigator.pop(context);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('${team1.name} vs ${team2.name}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Scoring Help'),
                  content: const Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('• Tap "Start Match" to begin.'),
                      SizedBox(height: 8),
                      Text('• Use +1, +2, +3 buttons to score.'),
                      SizedBox(height: 8),
                      Text('• Tap the score number to manually edit it.'),
                      SizedBox(height: 8),
                      Text(
                        '• Max points per round: 5 (Sparring) / 10 (Combat).',
                      ),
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
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (_isMatchEnded)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 16),
                color: Colors.redAccent,
                child: Text(
                  _matchEndMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),

            // Teams Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      team1.name,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(color: Colors.red),
                    ),
                    GestureDetector(
                      onTap: () => _showScoreCorrectionDialog(
                        context,
                        match,
                        true,
                        match.team1RoundScores[match.currentRound] ?? 0,
                      ),
                      child: Text(
                        '${match.team1RoundScores[match.currentRound] ?? 0}',
                        style: Theme.of(context).textTheme.displayLarge
                            ?.copyWith(
                              decoration: TextDecoration.underline,
                              decorationStyle: TextDecorationStyle.dotted,
                            ),
                      ),
                    ),
                    Text(
                      'Total: ${match.team1Score}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text('VS'),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        match.type == MatchType.combatSparring
                            ? 'Combat (10)'
                            : 'Sparring (5)',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      team2.name,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(color: Colors.blue),
                    ),
                    GestureDetector(
                      onTap: () => _showScoreCorrectionDialog(
                        context,
                        match,
                        false,
                        match.team2RoundScores[match.currentRound] ?? 0,
                      ),
                      child: Text(
                        '${match.team2RoundScores[match.currentRound] ?? 0}',
                        style: Theme.of(context).textTheme.displayLarge
                            ?.copyWith(
                              decoration: TextDecoration.underline,
                              decorationStyle: TextDecorationStyle.dotted,
                            ),
                      ),
                    ),
                    Text(
                      'Total: ${match.team2Score}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ],
            ),
            const Divider(),

            // Timer
            Text(
              '${(_timeLeft.watch(context) ~/ 60).toString().padLeft(2, '0')}:${(_timeLeft.watch(context) % 60).toString().padLeft(2, '0')}',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(
                    _isRunning.watch(context) ? Icons.pause : Icons.play_arrow,
                  ),
                  onPressed:
                      (_isMatchEnded ||
                          match.team1ActiveMembers.isEmpty ||
                          match.team2ActiveMembers.isEmpty)
                      ? null
                      : _toggleTimer,
                  iconSize: 48,
                ),
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed:
                      (match.team1ActiveMembers.isEmpty ||
                          match.team2ActiveMembers.isEmpty)
                      ? null
                      : _resetTimer,
                  iconSize: 48,
                ),
              ],
            ),
            const Divider(),

            // Round Info
            Text(
              'Round ${match.currentRound}',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            // Competitor Selection or Active Fighters
            if (match.team1ActiveMembers.isEmpty ||
                match.team2ActiveMembers.isEmpty) ...[
              const SizedBox(height: 16),
              Text(
                'Select 3 Competitors per Team',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Team 1 Selection
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text(
                              team1.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _selectedTeam1MemberIds.clear();
                                  _selectedTeam1MemberIds.addAll(
                                    team1.roster.map((m) => m.id),
                                  );
                                });
                              },
                              child: const Text('Select All'),
                            ),
                            ...team1.roster.map(
                              (member) => CheckboxListTile(
                                title: Text(member.name),
                                value: _selectedTeam1MemberIds.contains(
                                  member.id,
                                ),
                                onChanged: (bool? value) {
                                  setState(() {
                                    if (value == true) {
                                      _selectedTeam1MemberIds.add(member.id);
                                    } else {
                                      _selectedTeam1MemberIds.remove(member.id);
                                    }
                                  });
                                },
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Team 2 Selection
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Text(
                              team2.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  _selectedTeam2MemberIds.clear();
                                  _selectedTeam2MemberIds.addAll(
                                    team2.roster.map((m) => m.id),
                                  );
                                });
                              },
                              child: const Text('Select All'),
                            ),
                            ...team2.roster.map(
                              (member) => CheckboxListTile(
                                title: Text(member.name),
                                value: _selectedTeam2MemberIds.contains(
                                  member.id,
                                ),
                                onChanged: (bool? value) {
                                  setState(() {
                                    if (value == true) {
                                      _selectedTeam2MemberIds.add(member.id);
                                    } else {
                                      _selectedTeam2MemberIds.remove(member.id);
                                    }
                                  });
                                },
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: canStartMatch() ? startMatch : null,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text('Start Match'),
              ),
            ] else ...[
              // Active Fighters Display
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      match
                          .team1ActiveMembers[(match.currentRound - 1) %
                              match.team1ActiveMembers.length]
                          .name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text('fighting (Round ${match.currentRound})'),
                    Text(
                      match
                          .team2ActiveMembers[(match.currentRound - 1) %
                              match.team2ActiveMembers.length]
                          .name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),

              if (!_isRunning.watch(context) && !_isMatchEnded)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: ElevatedButton(
                    onPressed: _toggleTimer,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(200, 48),
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      _timeLeft.watch(context) < 90
                          ? 'RESUME ROUND'
                          : 'START ROUND',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              // Scoring Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Team 1 Buttons
                  Column(
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade100,
                        ),
                        onPressed: _isMatchEnded
                            ? null
                            : () => addPoints(1, true),
                        child: const Text('+1 Point'),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade200,
                        ),
                        onPressed: _isMatchEnded
                            ? null
                            : () => addPoints(2, true),
                        child: const Text('+2 Points'),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade300,
                        ),
                        onPressed: _isMatchEnded
                            ? null
                            : () => addPoints(3, true),
                        child: const Text('+3 Points'),
                      ),
                    ],
                  ),
                  // Team 2 Buttons
                  Column(
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade100,
                        ),
                        onPressed: _isMatchEnded
                            ? null
                            : () => addPoints(1, false),
                        child: const Text('+1 Point'),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade200,
                        ),
                        onPressed: _isMatchEnded
                            ? null
                            : () => addPoints(2, false),
                        child: const Text('+2 Points'),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade300,
                        ),
                        onPressed: _isMatchEnded
                            ? null
                            : () => addPoints(3, false),
                        child: const Text('+3 Points'),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // End Match / Next Round
              Builder(
                builder: (context) {
                  if (match.currentRound < match.team1ActiveMembers.length) {
                    return ElevatedButton(
                      onPressed: () {
                        nextRound(match.id);
                        _resetTimer();
                      },
                      child: const Text('Next Round'),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
              const SizedBox(height: 8),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
                onPressed: () async {
                  final roundsRemaining =
                      match.currentRound < match.team1ActiveMembers.length;

                  if (roundsRemaining) {
                    final shouldEnd = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('End Match Early?'),
                        content: const Text(
                          'There are still rounds remaining. Are you sure you want to end the match now?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            child: const Text('End Match'),
                          ),
                        ],
                      ),
                    );

                    if (shouldEnd != true) return;
                  }

                  // Determine winner
                  final winnerId = match.team1Score > match.team2Score
                      ? team1.id
                      : team2.id;
                  completeMatch(match.id, winnerId);
                  if (context.mounted) {
                    context.router.pop();
                  }
                },
                child: const Text('End Match'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
