import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/match_provider.dart';
import 'match_details_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matchesAsync = ref.watch(matchListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Upcoming Matches 123"),
        centerTitle: true,
      ),
      body: matchesAsync.when(
        data: (matches) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: matches.length,
            itemBuilder: (context, index) {
              final match = matches[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                elevation: 4,
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: Text(
                    "${match.team1} vs ${match.team2}",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "${match.format} • ${match.venue}\n${match.status}",
                  ),
                  onTap: () {
                    print("Tapped: ${match.matchId}");

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            MatchDetailsScreen(match: match),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
        loading: () =>
        const Center(child: CircularProgressIndicator()),
        error: (e, _) =>
            Center(child: Text("Error: $e")),
      ),
    );
  }
}