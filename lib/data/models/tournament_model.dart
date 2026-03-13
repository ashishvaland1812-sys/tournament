import '../../domain/entities/tournament_entity.dart';

class TournamentModel extends TournamentEntity {
  const TournamentModel({
    required super.id,
    required super.name,
    required super.entryFee,
    required super.prizePool,
    required super.totalSlots,
    required super.availableSlots,
    required super.game,
    required super.startDate,
  });

  factory TournamentModel.fromJson(Map<String, dynamic> json) {
    return TournamentModel(
      id: json['id'] as String,
      name: json['name'] as String,
      entryFee: (json['entryFee'] as num).toDouble(),
      prizePool: (json['prizePool'] as num).toDouble(),
      totalSlots: json['totalSlots'] as int,
      availableSlots: json['availableSlots'] as int,
      game: json['game'] as String,
      startDate: json['startDate'] as String,
    );
  }
}


List<TournamentModel> getMockTournaments() {
  return [
    const TournamentModel(
      id: 't1',
      name: 'BGMI Pro League S5',
      entryFee: 59,
      prizePool: 10000,
      totalSlots: 100,
      availableSlots: 23,
      game: 'BGMI',
      startDate: 'Mar 20, 2025',
    ),
    const TournamentModel(
      id: 't2',
      name: 'Free Fire Grand Prix',
      entryFee: 49,
      prizePool: 5000,
      totalSlots: 50,
      availableSlots: 0,
      game: 'Free Fire',
      startDate: 'Mar 22, 2025',
    ),
    const TournamentModel(
      id: 't3',
      name: 'Valorant Invitational',
      entryFee: 129,
      prizePool: 25000,
      totalSlots: 32,
      availableSlots: 8,
      game: 'Valorant',
      startDate: 'Mar 25, 2025',
    ),
    const TournamentModel(
      id: 't4',
      name: 'COD Mobile Cup',
      entryFee: 77,
      prizePool: 15000,
      totalSlots: 64,
      availableSlots: 41,
      game: 'COD Mobile',
      startDate: 'Mar 28, 2025',
    ),
    const TournamentModel(
      id: 't5',
      name: 'Clash Royale Masters',
      entryFee: 25,
      prizePool: 3000,
      totalSlots: 128,
      availableSlots: 77,
      game: 'Clash Royale',
      startDate: 'Apr 1, 2025',
    ),
    const TournamentModel(
      id: 't6',
      name: 'PUBG Mobile Champion',
      entryFee: 249,
      prizePool: 50000,
      totalSlots: 100,
      availableSlots: 12,
      game: 'PUBG Mobile',
      startDate: 'Apr 5, 2025',
    ),
  ];
}
