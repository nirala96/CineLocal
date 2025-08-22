import 'dart:io';
import 'package:arunproject/data/models/movie.dart' as DM;
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DataClassName('MovieRow')
class Movies extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text()();
  TextColumn get posterPath => text().nullable()();
  TextColumn get backdropPath => text().nullable()();
  TextColumn get overview => text().withDefault(const Constant(''))();
  TextColumn get releaseDate => text().nullable()();
  TextColumn get localPoster => text().nullable()();
  TextColumn get localBackdrop => text().nullable()();
  RealColumn get voteAverage => real().nullable()();
  BoolColumn get isTrending => boolean().withDefault(const Constant(false))();
  BoolColumn get isNowPlaying => boolean().withDefault(const Constant(false))();
  BoolColumn get isBookmarked => boolean().withDefault(const Constant(false))();
  BoolColumn get isUpcoming => boolean().withDefault(const Constant(false))();
  
  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Movies])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());

  @override
  int get schemaVersion => 1;

  // upserts
  Future<void> upsertMovies(List<MoviesCompanion> rows) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(movies, rows);
    });
  }
Stream<List<DM.Movie>> watchTrending() =>
  (select(movies)..where((t) => t.isTrending.equals(true))).watch().map(_toDomain);

Stream<List<DM.Movie>> watchNowPlaying() =>
  (select(movies)..where((t) => t.isNowPlaying.equals(true))).watch().map(_toDomain);

Stream<List<DM.Movie>> watchUpcoming() =>
  (select(movies)..where((t) => t.isUpcoming.equals(true)))
      .watch()
      .map(_toDomain);


Stream<List<DM.Movie>> watchBookmarks() =>
  (select(movies)..where((t) => t.isBookmarked.equals(true))).watch().map(_toDomain);



Future<DM.Movie?> getMovie(int id) async {
  final row = await (select(movies)..where((t) => t.id.equals(id))).getSingleOrNull(); // MovieRow?
  return row == null ? null : _map(row);
}

Future<void> setBookmark(int id, bool value) {
  return (update(movies)..where((t) => t.id.equals(id)))
      .write(MoviesCompanion(isBookmarked: Value(value)));
}
static List<DM.Movie> _toDomain(List<MovieRow> rows) => rows.map(_map).toList();

static DM.Movie _map(MovieRow r) => DM.Movie(
  id: r.id,
  title: r.title,
  posterPath: r.posterPath,
  backdropPath: r.backdropPath,
  overview: r.overview,
  releaseDate: r.releaseDate,
  voteAverage: r.voteAverage,
);
}

LazyDatabase _open() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'app.db'));
    return NativeDatabase(file);
  });
}
