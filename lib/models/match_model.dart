class MatchModel {
  final String matchId;
  final String team1;
  final String team2;
  final String team1Id;
  final String team2Id;
  final String venue;
  final String city;
  final String date;
  final String format;
  final String status;

  MatchModel({
    required this.matchId,
    required this.team1,
    required this.team2,
    required this.team1Id,
    required this.team2Id,
    required this.venue,
    required this.city,
    required this.date,
    required this.format,
    required this.status,
  });
}