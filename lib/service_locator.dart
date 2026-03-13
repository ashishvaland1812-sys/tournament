import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'data/datasources/auth_local_datasource.dart';
import 'data/datasources/auth_remote_datasource.dart';
import 'data/datasources/tournament_local_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/tournament_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/tournament_repository.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/leaderboard_provider.dart';
import 'presentation/providers/tournament_provider.dart';

class ServiceLocator {
  ServiceLocator._();

  static late SharedPreferences _prefs;
  static late AuthRepository authRepository;
  static late TournamentRepository tournamentRepository;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();

    const secureStorage = FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    );

    final authRemoteDs =
        AuthRemoteDataSourceImpl(client: http.Client());
    final authLocalDs =
        AuthLocalDataSourceImpl(secureStorage: secureStorage);
    final tournamentLocalDs =
        TournamentLocalDataSourceImpl(prefs: _prefs);

    authRepository = AuthRepositoryImpl(
      remoteDataSource: authRemoteDs,
      localDataSource: authLocalDs,
    );

    tournamentRepository = TournamentRepositoryImpl(
      localDataSource: tournamentLocalDs,
    );
  }

  static AuthProvider get authProvider =>
      AuthProvider(authRepository: authRepository);

  static TournamentProvider get tournamentProvider =>
      TournamentProvider(repository: tournamentRepository);

  static LeaderboardProvider get leaderboardProvider =>
      LeaderboardProvider(repository: tournamentRepository);
}
