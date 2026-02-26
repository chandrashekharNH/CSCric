import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/player_repository.dart';
import '../api/rapid_api_service.dart';

// Rapid API Provider
final rapidApiProvider =
Provider((ref) => RapidApiService());

// Player Repository Provider
final playerRepositoryProvider = Provider(
      (ref) => PlayerRepository(
    ref.read(rapidApiProvider),
  ),
);

// Squad Provider (per team)
final squadProvider =
FutureProvider.family((ref, String teamId) {
  return ref
      .read(playerRepositoryProvider)
      .fetchSquad(teamId);
});