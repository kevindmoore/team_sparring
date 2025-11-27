import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/models.dart';
import '../signals/tournament_signal.dart'; // For byeId

class CsvExportService {
  static Future<void> exportTournamentResults(
    List<Match> matches,
    List<Team> teams,
  ) async {
    final List<List<dynamic>> rows = [];

    // Header
    rows.add([
      'Match ID',
      'Type',
      'Round',
      'Bracket Index',
      'Team 1',
      'Team 1 Score',
      'Team 2',
      'Team 2 Score',
      'Winner',
      'Status',
    ]);

    // Data
    for (final match in matches) {
      final team1 = teams.firstWhere(
        (t) => t.id == match.team1Id,
        orElse: () => Team(
          id: 'unknown',
          name: match.team1Id == byeId ? 'BYE' : 'Unknown',
          roster: [],
        ),
      );
      final team2 = teams.firstWhere(
        (t) => t.id == match.team2Id,
        orElse: () => Team(
          id: 'unknown',
          name: match.team2Id == byeId ? 'BYE' : 'Unknown',
          roster: [],
        ),
      );

      String winnerName = '';
      if (match.winnerId != null) {
        if (match.winnerId == byeId) {
          winnerName = 'BYE';
        } else {
          final winnerTeam = teams.firstWhere(
            (t) => t.id == match.winnerId,
            orElse: () => Team(id: 'unknown', name: 'Unknown', roster: []),
          );
          winnerName = winnerTeam.name;
        }
      }

      rows.add([
        match.id,
        match.type.name,
        match.tournamentRound,
        match.bracketIndex,
        team1.name,
        match.team1Score,
        team2.name,
        match.team2Score,
        winnerName,
        match.status.name,
      ]);
    }

    final String csv = const ListToCsvConverter().convert(rows);

    final directory = await getTemporaryDirectory();
    final path = '${directory.path}/tournament_results.csv';
    final file = File(path);
    await file.writeAsString(csv);

    await Share.shareXFiles([XFile(path)], text: 'Tournament Results');
  }
}
