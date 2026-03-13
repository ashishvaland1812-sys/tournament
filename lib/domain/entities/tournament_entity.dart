import 'package:equatable/equatable.dart';

class TournamentEntity extends Equatable {
  final String id;
  final String name;
  final double entryFee;
  final double prizePool;
  final int totalSlots;
  final int availableSlots;
  final String game;
  final String startDate;

  const TournamentEntity({
    required this.id,
    required this.name,
    required this.entryFee,
    required this.prizePool,
    required this.totalSlots,
    required this.availableSlots,
    required this.game,
    required this.startDate,
  });

  bool get isFull => availableSlots <= 0;

  TournamentEntity copyWith({
    String? id,
    String? name,
    double? entryFee,
    double? prizePool,
    int? totalSlots,
    int? availableSlots,
    String? game,
    String? startDate,
  }) {
    return TournamentEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      entryFee: entryFee ?? this.entryFee,
      prizePool: prizePool ?? this.prizePool,
      totalSlots: totalSlots ?? this.totalSlots,
      availableSlots: availableSlots ?? this.availableSlots,
      game: game ?? this.game,
      startDate: startDate ?? this.startDate,
    );
  }

  @override
  List<Object?> get props =>
      [id, name, entryFee, prizePool, totalSlots, availableSlots, game, startDate];
}
