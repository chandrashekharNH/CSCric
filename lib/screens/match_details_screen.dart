import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/match_model.dart';
import '../providers/player_provider.dart';

class MatchDetailsScreen extends ConsumerWidget {
  final MatchModel match;

  const MatchDetailsScreen({super.key, required this.match});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final team1 = ref.watch(squadProvider(match.team1Id));
    final team2 = ref.watch(squadProvider(match.team2Id));

    return Scaffold(
      appBar: AppBar(
        title: Text("${match.team1} vs ${match.team2}"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const Text("Team 1 Squad",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),

            team1.when(
              data: (players) => Column(
                children: players
                    .map((p) => ListTile(
                  title: Text(p.name),
                  subtitle: Text(p.role),
                ))
                    .toList(),
              ),
              loading: () =>
              const CircularProgressIndicator(),
              error: (e, _) =>
                  Text("Error: $e"),
            ),

            const SizedBox(height: 20),

            const Text("Team 2 Squad",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),

            team2.when(
              data: (players) => Column(
                children: players
                    .map((p) => ListTile(
                  title: Text(p.name),
                  subtitle: Text(p.role),
                ))
                    .toList(),
              ),
              loading: () =>
              const CircularProgressIndicator(),
              error: (e, _) =>
                  Text("Error: $e"),
            ),
          ],
        ),
      ),
    );
  }
}