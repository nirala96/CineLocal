import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import '../api/tmdb_api.dart';
import '../db/app_database.dart';
import '../mappers/movie_mapper.dart';
import '../models/movie.dart';

class MovieRepository {
  final TmdbApi api;
  final AppDatabase db;
  MovieRepository({required this.api, required this.db});

  Stream<List<Movie>> watchTrending() => db.watchTrending();
  Stream<List<Movie>> watchNowPlaying() => db.watchNowPlaying();
  Stream<List<Movie>> watchBookmarks() => db.watchBookmarks();

  Future<void> refreshTrending({int page = 1}) async {
  final res = await api.trending(page);

  final rows = await Future.wait(
    res.results.map((m) => toRow(m, trending: true)),
  );

  await db.upsertMovies(rows);
}

Future<void> refreshNowPlaying({int page = 1}) async {
  final res = await api.nowPlaying(page);

  final rows = await Future.wait(
    res.results.map((m) => toRow(m, nowPlaying: true)),
  );

  await db.upsertMovies(rows);
}

Future<void> refreshUpcoming({int page = 1}) async {
  final res = await api.upcoming(page);

  final rows = await Future.wait(
    res.results.map((m) => toRow(m, nowPlaying: true)),
  );

  await db.upsertMovies(rows);
}

Future<List<Movie>> search(String query, {int page = 1}) async {
  try {
    final res = await api.search(query, page);

    // write-through cache
    final rows = await Future.wait(
      res.results.map((m) => toRow(m)),
    );
    await db.upsertMovies(rows);

    return res.results;
  } catch (e) {
    // 🔥 fallback to local DB search
    final rows = await (db.select(db.movies)
          ..where((tbl) => tbl.title.like('%$query%')))
        .get();
    return rows
        .map((r) => Movie(
              id: r.id,
              title: r.title,
              posterPath: r.posterPath,
              backdropPath: r.backdropPath,
              overview: r.overview,
              releaseDate: r.releaseDate,
              voteAverage: r.voteAverage,
            ))
        .toList();
  }
}

Future<Movie> getDetails(int id) async {
  final cached = await db.getMovie(id);
  if (cached != null && cached.overview.isNotEmpty) return cached;

  final fresh = await api.movieDetails(id);

  final row = await toRow(fresh);
  await db.upsertMovies([row]);

  return fresh;
}


  Future<void> setBookmark(int id, bool isBookmarked) => db.setBookmark(id, isBookmarked);

}
