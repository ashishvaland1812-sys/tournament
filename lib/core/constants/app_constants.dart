class AppConstants {
  AppConstants._();

  static const String baseUrl = 'https://dummyjson.com';
  static const String loginEndpoint = '/auth/login';
  static const String meEndpoint = '/auth/me';

  static const String tokenKey = 'access_token';
  static const String userEmailKey = 'user_email';
  static const String walletKey = 'wallet_balance';
  static const String joinedTournamentsKey = 'joined_tournaments';

  static const double initialWalletBalance = 500.0;
  static const int leaderboardPageSize = 10;

  static const String appName = 'TournamentX';
}
