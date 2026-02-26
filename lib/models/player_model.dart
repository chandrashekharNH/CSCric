class PlayerModel {
  final String id;
  final String name;
  final String role;
  final String battingStyle;
  final String bowlingStyle;

  int recentRuns;
  int recentWickets;

  PlayerModel({
    required this.id,
    required this.name,
    required this.role,
    required this.battingStyle,
    required this.bowlingStyle,
    this.recentRuns = 0,
    this.recentWickets = 0,
  });

  double get fantasyScore {
    return (recentRuns * 0.5) +
        (recentWickets * 25);
  }
}