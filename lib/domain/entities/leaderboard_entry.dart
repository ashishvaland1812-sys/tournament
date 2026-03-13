import 'package:equatable/equatable.dart';

class LeaderboardEntry extends Equatable {
  final int rank;
  final String playerName;
  final int points;
  final String avatarUrl;

  const LeaderboardEntry({
    required this.rank,
    required this.playerName,
    required this.points,
    required this.avatarUrl,
  });

  @override
  List<Object?> get props => [rank, playerName, points, avatarUrl];
}
