import 'package:equatable/equatable.dart';
import 'package:football_live/data/models/server_model.dart';

class MatchModel extends Equatable {
  final String matchTime;
  final String matchStatus;
  final String homeTeamName;
  final String homeTeamLogo;
  final String awayTeamName;
  final String awayTeamLogo;
  final String leagueName;
  final List<ServerModel> servers;

  const MatchModel({
    required this.matchTime,
    required this.matchStatus,
    required this.homeTeamName,
    required this.homeTeamLogo,
    required this.awayTeamName,
    required this.awayTeamLogo,
    required this.leagueName,
    required this.servers,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      matchTime: json['match_time'] ?? '',
      matchStatus: json['match_status'] ?? '',
      homeTeamName: json['home_team_name'] ?? '',
      homeTeamLogo: json['home_team_logo'] ?? '',
      awayTeamName: json['away_team_name'] ?? '',
      awayTeamLogo: json['away_team_logo'] ?? '',
      leagueName: json['league_name'] ?? '',
      servers: (json['servers'] as List? ?? [])
          .map((server) => ServerModel.fromJson(server))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'match_time': matchTime,
      'match_status': matchStatus,
      'home_team_name': homeTeamName,
      'home_team_logo': homeTeamLogo,
      'away_team_name': awayTeamName,
      'away_team_logo': awayTeamLogo,
      'league_name': leagueName,
      'servers': servers.map((server) => server.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [
        matchTime,
        matchStatus,
        homeTeamName,
        homeTeamLogo,
        awayTeamName,
        awayTeamLogo,
        leagueName,
        servers,
      ];
}