import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';

abstract class TournamentLocalDataSource {
  Future<double> getWalletBalance();
  Future<void> saveWalletBalance(double balance);
  Future<Set<String>> getJoinedTournaments();
  Future<void> addJoinedTournament(String tournamentId);
}

class TournamentLocalDataSourceImpl implements TournamentLocalDataSource {
  final SharedPreferences prefs;

  const TournamentLocalDataSourceImpl({required this.prefs});

  @override
  Future<double> getWalletBalance() async {
    return prefs.getDouble(AppConstants.walletKey) ??
        AppConstants.initialWalletBalance;
  }

  @override
  Future<void> saveWalletBalance(double balance) async {
    await prefs.setDouble(AppConstants.walletKey, balance);
  }

  @override
  Future<Set<String>> getJoinedTournaments() async {
    final jsonStr = prefs.getString(AppConstants.joinedTournamentsKey);
    if (jsonStr == null) return {};
    final list = jsonDecode(jsonStr) as List<dynamic>;
    return list.map((e) => e as String).toSet();
  }

  @override
  Future<void> addJoinedTournament(String tournamentId) async {
    final joined = await getJoinedTournaments();
    joined.add(tournamentId);
    await prefs.setString(
      AppConstants.joinedTournamentsKey,
      jsonEncode(joined.toList()),
    );
  }
}
