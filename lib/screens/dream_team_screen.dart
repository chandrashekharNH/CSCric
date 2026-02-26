import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/match_model.dart';
import '../models/player_model.dart';
import '../providers/player_provider.dart';
import '../services/dream_team_engine.dart';

class DreamTeamScreen extends ConsumerWidget {
  final MatchModel match;

  const DreamTeamScreen({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final team1Async =
    ref.watch(squadProvider(match.team1Id));
    final team2Async =
    ref.watch(squadProvider(match.team2Id));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dream Teams"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: team1Async.when(
          data: (team1Players) {
            return team2Async.when(
              data: (team2Players) {

                // Combine both squads
                List<PlayerModel> allPlayers = [
                  ...team1Players,
                  ...team2Players,
                ];

                // Temporary random stats (next step: real stats API)
                for (var p in allPlayers) {
                  p.recentRuns =
                      20 + (p.id.hashCode % 50);
                  p.recentWickets =
                      p.id.hashCode % 3;
                }

                final safeTeam =
                DreamTeamEngine.generateSafeTeam(
                    allPlayers);

                final megaTeam =
                DreamTeamEngine.generateMegaGLTeam(
                    allPlayers);

                return ListView(
                  children: [

                    const Text(
                      "🟢 SAFE TEAM",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold),
                    ),

                    const SizedBox(height: 10),

                    ...safeTeam.map((p) =>
                        ListTile(
                          title: Text(p.name),
                          subtitle: Text(
                              "${p.role} • Score: ${p.fantasyScore.toStringAsFixed(1)}"),
                        )),

                    const SizedBox(height: 20),

                    const Text(
                      "🔥 MEGA GL TEAM",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold),
                    ),

                    const SizedBox(height: 10),

                    ...megaTeam.map((p) =>
                        ListTile(
                          title: Text(p.name),
                          subtitle: Text(
                              "${p.role} • Score: ${p.fantasyScore.toStringAsFixed(1)}"),
                        )),
                  ],
                );
              },
              loading: () =>
              const Center(
                  child:
                  CircularProgressIndicator()),
              error: (e, _) =>
                  Center(child: Text("Error: $e")),
            );
          },
          loading: () =>
          const Center(
              child: CircularProgressIndicator()),
          error: (e, _) =>
              Center(child: Text("Error: $e")),
        ),
      ),
    );
  }
}