import 'package:arunproject/core/env/app_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/network/dio_client.dart';
import 'data/api/tmdb_api.dart';
import 'data/db/app_database.dart';
import 'data/repo/movie_repository.dart';
import 'routing/app_router.dart';

final dbProvider = Provider<AppDatabase>((_) => AppDatabase());
final apiProvider = Provider<TmdbApi>((_) => TmdbApi(buildDio()));
final repoProvider = Provider<MovieRepository>((ref) => MovieRepository(api: ref.read(apiProvider), db: ref.read(dbProvider)));

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔥 load .env before using TMDB_API_KEY anywhere
  await dotenv.load(fileName: ".env");

  runApp(
    const ProviderScope(
      child: MoviesApp(),
    ),
  );
}
class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ReelTime',
      themeMode: ThemeMode.dark,             
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212), 
        primaryColor: Colors.redAccent,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.redAccent,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70),
          bodyLarge: TextStyle(color: Colors.white),
        ),
      ),
      routerConfig: router,
    );
  }
}

