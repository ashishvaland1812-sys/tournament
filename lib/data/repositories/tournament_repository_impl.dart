import '../../domain/entities/leaderboard_entry.dart';
import '../../domain/entities/tournament_entity.dart';
import '../../domain/repositories/tournament_repository.dart';
import '../datasources/tournament_local_datasource.dart';
import '../models/leaderboard_model.dart';
import '../models/tournament_model.dart';

class TournamentRepositoryImpl implements TournamentRepository {
  final TournamentLocalDataSource localDataSource;


  late List<TournamentModel> _tournaments;
  final List<LeaderboardModel> _leaderboard = getMockLeaderboard();

  TournamentRepositoryImpl({required this.localDataSource}) {
    _tournaments = getMockTournaments();
  }

  @override
  Future<List<TournamentEntity>> getTournaments() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return List.from(_tournaments);
  }

  @override
  Future<List<LeaderboardEntry>> getLeaderboard({
    required int page,
    required int pageSize,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final start = page * pageSize;
    if (start >= _leaderboard.length) return [];
    final end = (start + pageSize).clamp(0, _leaderboard.length);
    return _leaderboard.sublist(start, end);
  }

  @override
  Future<void> joinTournament(String tournamentId) async {
    final index = _tournaments.indexWhere((t) => t.id == tournamentId);
    if (index != -1) {
      final tournament = _tournaments[index];
      _tournaments[index] = TournamentModel(
        id: tournament.id,
        name: tournament.name,
        entryFee: tournament.entryFee,
        prizePool: tournament.prizePool,
        totalSlots: tournament.totalSlots,
        availableSlots: tournament.availableSlots - 1,
        game: tournament.game,
        startDate: tournament.startDate,
      );
    }
    await localDataSource.addJoinedTournament(tournamentId);
  }

  @override
  Future<Set<String>> getJoinedTournaments() async {
    return localDataSource.getJoinedTournaments();
  }

  @override
  Future<double> getWalletBalance() async {
    return localDataSource.getWalletBalance();
  }

  @override
  Future<void> updateWalletBalance(double newBalance) async {
    await localDataSource.saveWalletBalance(newBalance);
  }
}
