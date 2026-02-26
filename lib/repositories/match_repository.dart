import '../api/api_service.dart';
import '../api/rapid_api_service.dart';
import '../models/match_model.dart';

class MatchRepository {
  final ApiService cricketApi;
  final RapidApiService rapidApi;

  MatchRepository(this.cricketApi, this.rapidApi);

  Future<List<MatchModel>> fetchMatches() async {

    try {
      final response = await cricketApi.getUpcomingMatches();
      final data = response.data["data"] as List;

      return data.map((e) {
        return MatchModel(
          matchId: e["id"].toString(),
          team1: e["teamInfo"]?[0]?["name"] ?? "",
          team2: e["teamInfo"]?[1]?["name"] ?? "",
          team1Id: e["teamInfo"]?[0]?["id"]?.toString() ?? "",
          team2Id: e["teamInfo"]?[1]?["id"]?.toString() ?? "",
          venue: e["venue"] ?? "",
          city: "",
          date: e["date"] ?? "",
          format: e["matchType"] ?? "",
          status: e["status"] ?? "",
        );
      }).toList();

    } catch (e) {

      print("CricketData failed. Switching to RapidAPI...");

      final response = await rapidApi.getUpcomingMatches();
      final typeMatches = response.data["typeMatches"];

      if (typeMatches == null) return [];

      List<MatchModel> result = [];

      for (var type in typeMatches) {

        final seriesMatches = type["seriesMatches"];
        if (seriesMatches == null) continue;

        for (var series in seriesMatches) {

          final wrapper = series["seriesAdWrapper"];
          if (wrapper == null) continue;

          final matches = wrapper["matches"];
          if (matches == null) continue;

          for (var match in matches) {

            final info = match["matchInfo"];
            if (info == null) continue;

            result.add(
              MatchModel(
                matchId: info["matchId"].toString(),
                team1: info["team1"]?["teamName"] ?? "",
                team2: info["team2"]?["teamName"] ?? "",
                team1Id:
                info["team1"]?["teamId"]?.toString() ?? "",
                team2Id:
                info["team2"]?["teamId"]?.toString() ?? "",
                venue:
                info["venueInfo"]?["ground"] ?? "",
                city:
                info["venueInfo"]?["city"] ?? "",
                date: info["startDate"] ?? "",
                format:
                info["matchFormat"] ?? "",
                status: info["status"] ?? "",
              ),
            );
          }
        }
      }

      return result;
    }
  }
}