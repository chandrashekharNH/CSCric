import '../models/player_model.dart';

class DreamTeamEngine {

  static List<PlayerModel> generateSafeTeam(
      List<PlayerModel> players) {

    players.sort(
            (a, b) =>
            b.fantasyScore.compareTo(a.fantasyScore));

    return players.take(11).toList();
  }

  static List<PlayerModel> generateMegaGLTeam(
      List<PlayerModel> players) {

    players.shuffle();

    players.sort(
            (a, b) =>
            b.fantasyScore.compareTo(a.fantasyScore));

    final core =
    players.take(7).toList();

    final differential =
    players.skip(7).take(4).toList();

    return [...core, ...differential];
  }
}