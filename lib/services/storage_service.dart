import 'dart:convert';
import 'dart:io';
import 'package:lumberdash/lumberdash.dart';
import 'package:path_provider/path_provider.dart';
import '../models/models.dart';

class StorageService {
  static Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  static Future<File> get _teamsFile async {
    final path = await _localPath;
    return File('$path/teams.json');
  }

  static Future<File> get _matchesFile async {
    final path = await _localPath;
    return File('$path/matches.json');
  }

  static Future<void> saveTeams(List<Team> teams) async {
    try {
      final file = await _teamsFile;
      final jsonList = teams.map((t) => t.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      logMessage('Error saving teams: $e');
    }
  }

  static Future<List<Team>> loadTeams() async {
    try {
      final file = await _teamsFile;
      if (!await file.exists()) return [];
      final content = await file.readAsString();
      final jsonList = jsonDecode(content) as List;
      return jsonList.map((json) => Team.fromJson(json)).toList();
    } catch (e) {
      logMessage('Error loading teams: $e');
      return [];
    }
  }

  static Future<void> saveMatches(List<Match> matches) async {
    try {
      final file = await _matchesFile;
      final jsonList = matches.map((m) => m.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      logMessage('Error saving matches: $e');
    }
  }

  static Future<List<Match>> loadMatches() async {
    try {
      final file = await _matchesFile;
      if (!await file.exists()) return [];
      final content = await file.readAsString();
      final jsonList = jsonDecode(content) as List;
      return jsonList.map((json) => Match.fromJson(json)).toList();
    } catch (e) {
      logMessage('Error loading matches: $e');
      return [];
    }
  }

  static Future<void> clearData() async {
    try {
      final teamsFile = await _teamsFile;
      final matchesFile = await _matchesFile;
      if (await teamsFile.exists()) await teamsFile.delete();
      if (await matchesFile.exists()) await matchesFile.delete();
    } catch (e) {
      logMessage('Error clearing data: $e');
    }
  }
}
