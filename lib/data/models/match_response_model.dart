import 'package:equatable/equatable.dart';
import 'package:football_live/data/models/match_model.dart';

class MatchesResponseModel extends Equatable {
  final List<MatchModel> today;
  final List<MatchModel> tomorrow;
  final List<MatchModel> liveMatches;

  const MatchesResponseModel({
    required this.today,
    required this.tomorrow,
    required this.liveMatches,
  });

  factory MatchesResponseModel.fromJson(Map<String, dynamic> json) {
    return MatchesResponseModel(
      today: (json['today'] as List? ?? [])
          .map((match) => MatchModel.fromJson(match))
          .toList(),
      tomorrow: (json['tomorrow'] as List? ?? [])
          .map((match) => MatchModel.fromJson(match))
          .toList(),
      liveMatches: (json['liveMatches'] as List? ?? [])
          .map((match) => MatchModel.fromJson(match))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [today, tomorrow, liveMatches];
}