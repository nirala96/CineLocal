
class AppConfig {
  static const String tmdbBaseUrl = 'https://api.themoviedb.org/3';
  // Put your key in --dart-define=TMDB_API_KEY=xxxx
  static const String apiKey =
      String.fromEnvironment('TMDB_API_KEY', defaultValue: '');
  static const String imageBase = 'https://image.tmdb.org/t/p/w500';
}