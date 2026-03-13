import '../entities/tournament_entity.dart';
import '../entities/leaderboard_entry.dart';

abstract class TournamentRepository {
  Future<List<TournamentEntity>> getTournaments();

  Future<List<LeaderboardEntry>> getLeaderboard({
    required int page,
    required int pageSize,
  });

  Future<void> joinTournament(String tournamentId);

  Future<Set<String>> getJoinedTournaments();

  Future<double> getWalletBalance();

  Future<void> updateWalletBalance(double newBalance);
}
