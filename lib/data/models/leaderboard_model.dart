import '../../domain/entities/leaderboard_entry.dart';

class LeaderboardModel extends LeaderboardEntry {
  const LeaderboardModel({
    required super.rank,
    required super.playerName,
    required super.points,
    required super.avatarUrl,
  });
}

List<LeaderboardModel> getMockLeaderboard() {
  final players = [
    ('Salaman', 9850),
    ('Sahrukh', 9720),
    ('Akshay', 9600),
    ('Brijesh', 9450),
    ('yash', 9300),
    ('Ashish', 9150),
    ('Jaypal', 9000),
    ('Chirag', 8850),
    ('Nensy', 8700),
    ('Nikul', 8560),
    ('Nisant', 8400),
    ('Dhruvi', 8250),
    ('Tanya', 8100),
    ('Daksha', 7950),
    ('Tarang', 7800),
    ('Manish', 7650),
    ('Arpit', 7500),
    ('Shreenath', 7350),
    ('Mital', 7200),
    ('Krishna', 7050),
    ('Disha', 6900),
    ('Lakit', 6750),
    ('Sneha', 6600),
    ('Krupa', 6450),
    ('Hemansi', 6300),
  ];

  return players.asMap().entries.map((entry) {
    final rank = entry.key + 1;
    final name = entry.value.$1;
    final points = entry.value.$2;
    return LeaderboardModel(
      rank: rank,
      playerName: name,
      points: points,
      avatarUrl: 'https://dummyjson.com/icon/$name/64',
    );
  }).toList();
}
