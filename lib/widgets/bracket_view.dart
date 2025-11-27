import 'package:flutter/material.dart';
import '../models/models.dart';
import '../signals/tournament_signal.dart';

class BracketView extends StatelessWidget {
  final List<Match> matches;
  final List<Team> teams;
  final Function(Match) onMatchTap;

  const BracketView({
    super.key,
    required this.matches,
    required this.teams,
    required this.onMatchTap,
  });

  @override
  Widget build(BuildContext context) {
    // Group matches by round
    final rounds = <int, List<Match>>{};
    for (final match in matches) {
      rounds.putIfAbsent(match.tournamentRound, () => []).add(match);
    }

    // Sort rounds and matches within rounds
    final sortedRounds = rounds.keys.toList()..sort();
    for (final round in sortedRounds) {
      rounds[round]!.sort((a, b) => a.bracketIndex.compareTo(b.bracketIndex));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < sortedRounds.length; i++) ...[
            _buildRoundColumn(
              context,
              sortedRounds[i],
              rounds[sortedRounds[i]]!,
            ),
            if (i < sortedRounds.length - 1)
              SizedBox(
                width: 40,
                child: CustomPaint(
                  painter: BracketConnectorPainter(
                    leftCount: rounds[sortedRounds[i]]!.length,
                    rightCount: rounds[sortedRounds[i + 1]]!.length,
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildRoundColumn(
    BuildContext context,
    int round,
    List<Match> roundMatches,
  ) {
    return Container(
      width: 220,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: roundMatches
            .map((match) => _buildMatchCard(context, match))
            .toList(),
      ),
    );
  }

  Widget _buildMatchCard(BuildContext context, Match match) {
    final team1 = _getTeamName(match.team1Id);
    final team2 = _getTeamName(match.team2Id);
    final isCompleted = match.status == MatchStatus.completed;
    final isReady =
        !isCompleted &&
        match.team1Id != null &&
        match.team2Id != null &&
        match.team1Id != byeId &&
        match.team2Id != byeId;

    return GestureDetector(
      onTap: () {
        if (isReady) {
          onMatchTap(match);
        }
      },
      child: Card(
        elevation: isReady ? 4 : 1,
        color: isCompleted
            ? Colors.grey.shade200
            : (isReady ? Colors.white : Colors.grey.shade100),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: isReady
                ? Theme.of(context).primaryColor
                : Colors.transparent,
            width: isReady ? 2 : 0,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTeamRow(
                context,
                team1,
                match.winnerId == match.team1Id && match.winnerId != null,
              ),
              const Divider(height: 8),
              _buildTeamRow(
                context,
                team2,
                match.winnerId == match.team2Id && match.winnerId != null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTeamRow(BuildContext context, String name, bool isWinner) {
    return Row(
      children: [
        Expanded(
          child: Text(
            name,
            style: TextStyle(
              fontWeight: isWinner ? FontWeight.bold : FontWeight.normal,
              color: isWinner ? Colors.green.shade700 : Colors.black87,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (isWinner)
          Icon(Icons.check_circle, size: 16, color: Colors.green.shade700),
      ],
    );
  }

  String _getTeamName(String? teamId) {
    if (teamId == null) return 'Waiting...';
    if (teamId == byeId) return 'BYE';
    try {
      return teams.firstWhere((t) => t.id == teamId).name;
    } catch (e) {
      return 'Unknown';
    }
  }
}

class BracketConnectorPainter extends CustomPainter {
  final int leftCount;
  final int rightCount;

  BracketConnectorPainter({required this.leftCount, required this.rightCount});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade400
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final double leftStep = size.height / leftCount;
    final double rightStep = size.height / rightCount;

    for (int i = 0; i < rightCount; i++) {
      // Right point (destination)
      final rightY = rightStep * (i + 0.5);
      final rightPoint = Offset(size.width, rightY);

      // Left points (sources)
      final leftY1 = leftStep * (2 * i + 0.5);
      final leftY2 = leftStep * (2 * i + 1 + 0.5);

      final leftPoint1 = Offset(0, leftY1);
      final leftPoint2 = Offset(0, leftY2);

      final midX = size.width / 2;

      // Draw lines
      // Top source to mid
      canvas.drawLine(leftPoint1, Offset(midX, leftY1), paint);
      // Bottom source to mid
      canvas.drawLine(leftPoint2, Offset(midX, leftY2), paint);
      // Vertical connection
      canvas.drawLine(Offset(midX, leftY1), Offset(midX, leftY2), paint);
      // Mid to destination
      canvas.drawLine(Offset(midX, rightY), rightPoint, paint);
    }
  }

  @override
  bool shouldRepaint(covariant BracketConnectorPainter oldDelegate) {
    return oldDelegate.leftCount != leftCount ||
        oldDelegate.rightCount != rightCount;
  }
}
