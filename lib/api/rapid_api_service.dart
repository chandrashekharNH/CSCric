import 'package:dio/dio.dart';
import '../constants/api_constants.dart';

class RapidApiService {
  late Dio _dio;

  RapidApiService() {
    _dio = Dio(
      BaseOptions(
        // IMPORTANT: Must end with "/"
        baseUrl: "${ApiConstants.rapidBaseUrl}/",
        headers: {
          "X-RapidAPI-Key": ApiConstants.rapidApiKey,
          "X-RapidAPI-Host": ApiConstants.rapidHost,
        },
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );
  }

  /// Upcoming Matches
  Future<Response> getUpcomingMatches() async {
    return _dio.get(
      ApiConstants.rapidUpcomingEndpoint,
    );
  }

  /// Team Squad Players
  Future<Response> getTeamPlayers(String teamId) async {
    return _dio.get(
      "teams/get-players",
      queryParameters: {
        "teamId": teamId,
      },
    );
  }
}