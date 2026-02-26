import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../api/api_service.dart';
import '../../api/rapid_api_service.dart';
import '../../repositories/match_repository.dart';
import '../../models/match_model.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final rapidApiProvider = Provider((ref) => RapidApiService());

final matchRepositoryProvider = Provider(
      (ref) => MatchRepository(
    ref.read(apiServiceProvider),
    ref.read(rapidApiProvider),
  ),
);

final matchListProvider = FutureProvider<List<MatchModel>>(
      (ref) => ref.read(matchRepositoryProvider).fetchMatches(),
);