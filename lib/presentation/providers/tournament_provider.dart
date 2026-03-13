import 'package:flutter/foundation.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/tournament_entity.dart';
import '../../domain/repositories/tournament_repository.dart';

enum TournamentStatus { initial, loading, loaded, error }

class TournamentProvider extends ChangeNotifier {
  final TournamentRepository _repository;

  TournamentProvider({required TournamentRepository repository})
      : _repository = repository;

  TournamentStatus _status = TournamentStatus.initial;
  List<TournamentEntity> _tournaments = [];
  Set<String> _joinedTournaments = {};
  double _walletBalance = 500.0;
  String? _errorMessage;
  String? _actionMessage;
  bool _isActionSuccess = false;

  TournamentStatus get status => _status;
  List<TournamentEntity> get tournaments => List.unmodifiable(_tournaments);
  Set<String> get joinedTournaments => Set.unmodifiable(_joinedTournaments);
  double get walletBalance => _walletBalance;
  String? get errorMessage => _errorMessage;
  String? get actionMessage => _actionMessage;
  bool get isActionSuccess => _isActionSuccess;

  bool isJoined(String tournamentId) =>
      _joinedTournaments.contains(tournamentId);

  Future<void> loadTournaments() async {
    _status = TournamentStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _repository.getTournaments(),
        _repository.getJoinedTournaments(),
        _repository.getWalletBalance(),
      ]);

      _tournaments = results[0] as List<TournamentEntity>;
      _joinedTournaments = results[1] as Set<String>;
      _walletBalance = results[2] as double;
      _status = TournamentStatus.loaded;
    } catch (_) {
      _errorMessage = 'Failed to load tournaments. Please try again.';
      _status = TournamentStatus.error;
    }
    notifyListeners();
  }

  Future<void> joinTournament(TournamentEntity tournament) async {
    _actionMessage = null;
    _isActionSuccess = false;

   if (_joinedTournaments.contains(tournament.id)) {
      _actionMessage = 'You have already joined this tournament!';
      _isActionSuccess = false;
      notifyListeners();
      return;
    }

    if (tournament.isFull) {
      _actionMessage = 'Tournament is full!';
      _isActionSuccess = false;
      notifyListeners();
      return;
    }

    if (_walletBalance < tournament.entryFee) {
      _actionMessage =
          'Insufficient balance! You need ₹${tournament.entryFee.toStringAsFixed(0)} but have ₹${_walletBalance.toStringAsFixed(0)}';
      _isActionSuccess = false;
      notifyListeners();
      return;
    }

    try {
      final newBalance = _walletBalance - tournament.entryFee;
      await Future.wait([
        _repository.joinTournament(tournament.id),
        _repository.updateWalletBalance(newBalance),
      ]);

      _walletBalance = newBalance;
      _joinedTournaments = {..._joinedTournaments, tournament.id};

      _tournaments = _tournaments.map((t) {
        if (t.id == tournament.id) {
          return t.copyWith(availableSlots: t.availableSlots - 1);
        }
        return t;
      }).toList();

      _actionMessage =
          'Successfully joined ${tournament.name}! ₹${tournament.entryFee.toStringAsFixed(0)} deducted.';
      _isActionSuccess = true;
    } catch (_) {
      _actionMessage = 'Failed to join tournament. Please try again.';
      _isActionSuccess = false;
    }
    notifyListeners();
  }

  void clearActionMessage() {
    _actionMessage = null;
    notifyListeners();
  }
}
