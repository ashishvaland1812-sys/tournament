import 'package:flutter/foundation.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/leaderboard_entry.dart';
import '../../domain/repositories/tournament_repository.dart';

enum LeaderboardStatus { initial, loading, loaded, loadingMore, error }

class LeaderboardProvider extends ChangeNotifier {
  final TournamentRepository _repository;

  LeaderboardProvider({required TournamentRepository repository})
      : _repository = repository;

  LeaderboardStatus _status = LeaderboardStatus.initial;
  List<LeaderboardEntry> _entries = [];
  int _currentPage = 0;
  bool _hasMore = true;
  String? _errorMessage;

  LeaderboardStatus get status => _status;
  List<LeaderboardEntry> get entries => List.unmodifiable(_entries);
  bool get hasMore => _hasMore;
  bool get isLoadingMore => _status == LeaderboardStatus.loadingMore;
  String? get errorMessage => _errorMessage;

  Future<void> loadLeaderboard({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 0;
      _entries = [];
      _hasMore = true;
      _status = LeaderboardStatus.loading;
      notifyListeners();
    } else if (_status == LeaderboardStatus.initial) {
      _status = LeaderboardStatus.loading;
      notifyListeners();
    }

    try {
      final newEntries = await _repository.getLeaderboard(
        page: _currentPage,
        pageSize: AppConstants.leaderboardPageSize,
      );

      if (newEntries.isEmpty) {
        _hasMore = false;
      } else {
        _entries = [..._entries, ...newEntries];
        _currentPage++;
        _hasMore = newEntries.length == AppConstants.leaderboardPageSize;
      }
      _status = LeaderboardStatus.loaded;
    } catch (_) {
      _errorMessage = 'Failed to load leaderboard.';
      _status = LeaderboardStatus.error;
    }
    notifyListeners();
  }

  Future<void> loadMore() async {
    if (!_hasMore || _status == LeaderboardStatus.loadingMore) return;

    _status = LeaderboardStatus.loadingMore;
    notifyListeners();

    try {
      final newEntries = await _repository.getLeaderboard(
        page: _currentPage,
        pageSize: AppConstants.leaderboardPageSize,
      );

      if (newEntries.isEmpty) {
        _hasMore = false;
      } else {
        _entries = [..._entries, ...newEntries];
        _currentPage++;
        _hasMore = newEntries.length == AppConstants.leaderboardPageSize;
      }
      _status = LeaderboardStatus.loaded;
    } catch (_) {
      _status = LeaderboardStatus.loaded;
    }
    notifyListeners();
  }
}
