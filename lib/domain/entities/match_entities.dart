import 'package:equatable/equatable.dart';
import 'package:football_live/domain/entities/server_entities.dart';

class MatchEntity extends Equatable {
  final String matchTime;
  final String matchStatus;
  final String homeTeamName;
  final String homeTeamLogo;
  final String awayTeamName;
  final String awayTeamLogo;
  final String leagueName;
  final List<ServerEntity> servers;

  const MatchEntity({
    required this.matchTime,
    required this.matchStatus,
    required this.homeTeamName,
    required this.homeTeamLogo,
    required this.awayTeamName,
    required this.awayTeamLogo,
    required this.leagueName,
    required this.servers,
  });

  bool get isLive => matchStatus == 'live';
  
  String get formattedTime {
    final timestamp = int.tryParse(matchTime) ?? 0;
    if (timestamp == 0) return '';
    final date = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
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