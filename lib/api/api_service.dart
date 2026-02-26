import 'package:dio/dio.dart';
import '../constants/api_constants.dart';

class ApiService {
  late Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.cricketBaseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
      ),
    );
  }

  Future<Response> getUpcomingMatches() async {
    return await _dio.get(
      ApiConstants.cricketMatchesEndpoint,
      queryParameters: {
        "apikey": ApiConstants.cricketApiKey,
        "offset": 0,
      },
    );
  }
}