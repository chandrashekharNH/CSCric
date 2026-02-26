class ApiConstants {

  // CricketData API
  static const String cricketBaseUrl =
      "https://api.cricketdata.org/v1";

  static const String cricketApiKey =
      "1c6da953-fec0-4e09-899c-2903c8be13bb";

  static const String cricketMatchesEndpoint =
      "/matches";


  // RapidAPI - Cricbuzz
  static const String rapidBaseUrl =
      "https://cricbuzz-cricket.p.rapidapi.com";

  static const String rapidApiKey =
      "3b798ec0femsh816364e443c6139p1be7aejsn3e0c2045dc45";

  static const String rapidHost =
      "cricbuzz-cricket.p.rapidapi.com";

  static const rapidUpcomingEndpoint =
      "matches/upcoming";
}






// curl --request GET \
// --url https://cricbuzz-cricket.p.rapidapi.com/matches/v1/upcoming \
// --header 'x-rapidapi-host: cricbuzz-cricket.p.rapidapi.com' \
// --header 'x-rapidapi-key: 3b798ec0femsh816364e443c6139p1be7aejsn3e0c2045dc45'