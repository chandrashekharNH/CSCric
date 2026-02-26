import '../api/rapid_api_service.dart';
import '../models/player_model.dart';

class PlayerRepository {
  final RapidApiService rapidApi;

  PlayerRepository(this.rapidApi);

  Future<List<PlayerModel>> fetchSquad(
      String teamId) async {

    final response =
    await rapidApi.getTeamPlayers(teamId);

    final data = response.data["player"];

    List<PlayerModel> players = [];
    String currentRole = "";

    for (var item in data) {

      // Role header
      if (item["id"] == null) {
        currentRole = item["name"];
        continue;
      }

      players.add(
        PlayerModel(
          id: item["id"],
          name: item["name"],
          role: currentRole,
          battingStyle:
          item["battingStyle"] ?? "",
          bowlingStyle:
          item["bowlingStyle"] ?? "",
        ),
      );
    }

    return players;
  }
}