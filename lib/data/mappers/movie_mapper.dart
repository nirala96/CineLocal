import 'package:arunproject/core/env/app_config.dart';
import 'package:drift/drift.dart';
import '../db/app_database.dart';
import '../models/movie.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

Future<MoviesCompanion> toRow(Movie m, {bool trending=false, bool nowPlaying=false}) async {
  String? localPoster;
  String? localBackdrop;

  if (m.posterPath != null) {
    final url = '${AppConfig.imageBase}${m.posterPath}';
    final file = await DefaultCacheManager().getSingleFile(url);
    localPoster = file.path;
  }

  if (m.backdropPath != null) {
    final url = '${AppConfig.imageBase}${m.backdropPath}';
    final file = await DefaultCacheManager().getSingleFile(url);
    localBackdrop = file.path;
  }

  return MoviesCompanion.insert(
    id: Value(m.id),
    title: m.title,
    posterPath: Value(m.posterPath),
    backdropPath: Value(m.backdropPath),
    localPoster: Value(localPoster),
    localBackdrop: Value(localBackdrop),
    overview: Value(m.overview),
    releaseDate: Value(m.releaseDate),
    voteAverage: Value(m.voteAverage),
    isTrending: Value(trending),
    isNowPlaying: Value(nowPlaying),
  );
}
