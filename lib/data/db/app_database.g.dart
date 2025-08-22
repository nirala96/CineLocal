// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $MoviesTable extends Movies with TableInfo<$MoviesTable, MovieRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoviesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _posterPathMeta =
      const VerificationMeta('posterPath');
  @override
  late final GeneratedColumn<String> posterPath = GeneratedColumn<String>(
      'poster_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _backdropPathMeta =
      const VerificationMeta('backdropPath');
  @override
  late final GeneratedColumn<String> backdropPath = GeneratedColumn<String>(
      'backdrop_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _overviewMeta =
      const VerificationMeta('overview');
  @override
  late final GeneratedColumn<String> overview = GeneratedColumn<String>(
      'overview', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _releaseDateMeta =
      const VerificationMeta('releaseDate');
  @override
  late final GeneratedColumn<String> releaseDate = GeneratedColumn<String>(
      'release_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _localPosterMeta =
      const VerificationMeta('localPoster');
  @override
  late final GeneratedColumn<String> localPoster = GeneratedColumn<String>(
      'local_poster', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _localBackdropMeta =
      const VerificationMeta('localBackdrop');
  @override
  late final GeneratedColumn<String> localBackdrop = GeneratedColumn<String>(
      'local_backdrop', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _voteAverageMeta =
      const VerificationMeta('voteAverage');
  @override
  late final GeneratedColumn<double> voteAverage = GeneratedColumn<double>(
      'vote_average', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _isTrendingMeta =
      const VerificationMeta('isTrending');
  @override
  late final GeneratedColumn<bool> isTrending = GeneratedColumn<bool>(
      'is_trending', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_trending" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isNowPlayingMeta =
      const VerificationMeta('isNowPlaying');
  @override
  late final GeneratedColumn<bool> isNowPlaying = GeneratedColumn<bool>(
      'is_now_playing', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_now_playing" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isBookmarkedMeta =
      const VerificationMeta('isBookmarked');
  @override
  late final GeneratedColumn<bool> isBookmarked = GeneratedColumn<bool>(
      'is_bookmarked', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_bookmarked" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isUpcomingMeta =
      const VerificationMeta('isUpcoming');
  @override
  late final GeneratedColumn<bool> isUpcoming = GeneratedColumn<bool>(
      'is_upcoming', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_upcoming" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        posterPath,
        backdropPath,
        overview,
        releaseDate,
        localPoster,
        localBackdrop,
        voteAverage,
        isTrending,
        isNowPlaying,
        isBookmarked,
        isUpcoming
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movies';
  @override
  VerificationContext validateIntegrity(Insertable<MovieRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('poster_path')) {
      context.handle(
          _posterPathMeta,
          posterPath.isAcceptableOrUnknown(
              data['poster_path']!, _posterPathMeta));
    }
    if (data.containsKey('backdrop_path')) {
      context.handle(
          _backdropPathMeta,
          backdropPath.isAcceptableOrUnknown(
              data['backdrop_path']!, _backdropPathMeta));
    }
    if (data.containsKey('overview')) {
      context.handle(_overviewMeta,
          overview.isAcceptableOrUnknown(data['overview']!, _overviewMeta));
    }
    if (data.containsKey('release_date')) {
      context.handle(
          _releaseDateMeta,
          releaseDate.isAcceptableOrUnknown(
              data['release_date']!, _releaseDateMeta));
    }
    if (data.containsKey('local_poster')) {
      context.handle(
          _localPosterMeta,
          localPoster.isAcceptableOrUnknown(
              data['local_poster']!, _localPosterMeta));
    }
    if (data.containsKey('local_backdrop')) {
      context.handle(
          _localBackdropMeta,
          localBackdrop.isAcceptableOrUnknown(
              data['local_backdrop']!, _localBackdropMeta));
    }
    if (data.containsKey('vote_average')) {
      context.handle(
          _voteAverageMeta,
          voteAverage.isAcceptableOrUnknown(
              data['vote_average']!, _voteAverageMeta));
    }
    if (data.containsKey('is_trending')) {
      context.handle(
          _isTrendingMeta,
          isTrending.isAcceptableOrUnknown(
              data['is_trending']!, _isTrendingMeta));
    }
    if (data.containsKey('is_now_playing')) {
      context.handle(
          _isNowPlayingMeta,
          isNowPlaying.isAcceptableOrUnknown(
              data['is_now_playing']!, _isNowPlayingMeta));
    }
    if (data.containsKey('is_bookmarked')) {
      context.handle(
          _isBookmarkedMeta,
          isBookmarked.isAcceptableOrUnknown(
              data['is_bookmarked']!, _isBookmarkedMeta));
    }
    if (data.containsKey('is_upcoming')) {
      context.handle(
          _isUpcomingMeta,
          isUpcoming.isAcceptableOrUnknown(
              data['is_upcoming']!, _isUpcomingMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MovieRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovieRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      posterPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}poster_path']),
      backdropPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}backdrop_path']),
      overview: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}overview'])!,
      releaseDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}release_date']),
      localPoster: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_poster']),
      localBackdrop: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_backdrop']),
      voteAverage: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}vote_average']),
      isTrending: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_trending'])!,
      isNowPlaying: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_now_playing'])!,
      isBookmarked: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_bookmarked'])!,
      isUpcoming: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_upcoming'])!,
    );
  }

  @override
  $MoviesTable createAlias(String alias) {
    return $MoviesTable(attachedDatabase, alias);
  }
}

class MovieRow extends DataClass implements Insertable<MovieRow> {
  final int id;
  final String title;
  final String? posterPath;
  final String? backdropPath;
  final String overview;
  final String? releaseDate;
  final String? localPoster;
  final String? localBackdrop;
  final double? voteAverage;
  final bool isTrending;
  final bool isNowPlaying;
  final bool isBookmarked;
  final bool isUpcoming;
  const MovieRow(
      {required this.id,
      required this.title,
      this.posterPath,
      this.backdropPath,
      required this.overview,
      this.releaseDate,
      this.localPoster,
      this.localBackdrop,
      this.voteAverage,
      required this.isTrending,
      required this.isNowPlaying,
      required this.isBookmarked,
      required this.isUpcoming});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || posterPath != null) {
      map['poster_path'] = Variable<String>(posterPath);
    }
    if (!nullToAbsent || backdropPath != null) {
      map['backdrop_path'] = Variable<String>(backdropPath);
    }
    map['overview'] = Variable<String>(overview);
    if (!nullToAbsent || releaseDate != null) {
      map['release_date'] = Variable<String>(releaseDate);
    }
    if (!nullToAbsent || localPoster != null) {
      map['local_poster'] = Variable<String>(localPoster);
    }
    if (!nullToAbsent || localBackdrop != null) {
      map['local_backdrop'] = Variable<String>(localBackdrop);
    }
    if (!nullToAbsent || voteAverage != null) {
      map['vote_average'] = Variable<double>(voteAverage);
    }
    map['is_trending'] = Variable<bool>(isTrending);
    map['is_now_playing'] = Variable<bool>(isNowPlaying);
    map['is_bookmarked'] = Variable<bool>(isBookmarked);
    map['is_upcoming'] = Variable<bool>(isUpcoming);
    return map;
  }

  MoviesCompanion toCompanion(bool nullToAbsent) {
    return MoviesCompanion(
      id: Value(id),
      title: Value(title),
      posterPath: posterPath == null && nullToAbsent
          ? const Value.absent()
          : Value(posterPath),
      backdropPath: backdropPath == null && nullToAbsent
          ? const Value.absent()
          : Value(backdropPath),
      overview: Value(overview),
      releaseDate: releaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(releaseDate),
      localPoster: localPoster == null && nullToAbsent
          ? const Value.absent()
          : Value(localPoster),
      localBackdrop: localBackdrop == null && nullToAbsent
          ? const Value.absent()
          : Value(localBackdrop),
      voteAverage: voteAverage == null && nullToAbsent
          ? const Value.absent()
          : Value(voteAverage),
      isTrending: Value(isTrending),
      isNowPlaying: Value(isNowPlaying),
      isBookmarked: Value(isBookmarked),
      isUpcoming: Value(isUpcoming),
    );
  }

  factory MovieRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovieRow(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      posterPath: serializer.fromJson<String?>(json['posterPath']),
      backdropPath: serializer.fromJson<String?>(json['backdropPath']),
      overview: serializer.fromJson<String>(json['overview']),
      releaseDate: serializer.fromJson<String?>(json['releaseDate']),
      localPoster: serializer.fromJson<String?>(json['localPoster']),
      localBackdrop: serializer.fromJson<String?>(json['localBackdrop']),
      voteAverage: serializer.fromJson<double?>(json['voteAverage']),
      isTrending: serializer.fromJson<bool>(json['isTrending']),
      isNowPlaying: serializer.fromJson<bool>(json['isNowPlaying']),
      isBookmarked: serializer.fromJson<bool>(json['isBookmarked']),
      isUpcoming: serializer.fromJson<bool>(json['isUpcoming']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'posterPath': serializer.toJson<String?>(posterPath),
      'backdropPath': serializer.toJson<String?>(backdropPath),
      'overview': serializer.toJson<String>(overview),
      'releaseDate': serializer.toJson<String?>(releaseDate),
      'localPoster': serializer.toJson<String?>(localPoster),
      'localBackdrop': serializer.toJson<String?>(localBackdrop),
      'voteAverage': serializer.toJson<double?>(voteAverage),
      'isTrending': serializer.toJson<bool>(isTrending),
      'isNowPlaying': serializer.toJson<bool>(isNowPlaying),
      'isBookmarked': serializer.toJson<bool>(isBookmarked),
      'isUpcoming': serializer.toJson<bool>(isUpcoming),
    };
  }

  MovieRow copyWith(
          {int? id,
          String? title,
          Value<String?> posterPath = const Value.absent(),
          Value<String?> backdropPath = const Value.absent(),
          String? overview,
          Value<String?> releaseDate = const Value.absent(),
          Value<String?> localPoster = const Value.absent(),
          Value<String?> localBackdrop = const Value.absent(),
          Value<double?> voteAverage = const Value.absent(),
          bool? isTrending,
          bool? isNowPlaying,
          bool? isBookmarked,
          bool? isUpcoming}) =>
      MovieRow(
        id: id ?? this.id,
        title: title ?? this.title,
        posterPath: posterPath.present ? posterPath.value : this.posterPath,
        backdropPath:
            backdropPath.present ? backdropPath.value : this.backdropPath,
        overview: overview ?? this.overview,
        releaseDate: releaseDate.present ? releaseDate.value : this.releaseDate,
        localPoster: localPoster.present ? localPoster.value : this.localPoster,
        localBackdrop:
            localBackdrop.present ? localBackdrop.value : this.localBackdrop,
        voteAverage: voteAverage.present ? voteAverage.value : this.voteAverage,
        isTrending: isTrending ?? this.isTrending,
        isNowPlaying: isNowPlaying ?? this.isNowPlaying,
        isBookmarked: isBookmarked ?? this.isBookmarked,
        isUpcoming: isUpcoming ?? this.isUpcoming,
      );
  MovieRow copyWithCompanion(MoviesCompanion data) {
    return MovieRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      posterPath:
          data.posterPath.present ? data.posterPath.value : this.posterPath,
      backdropPath: data.backdropPath.present
          ? data.backdropPath.value
          : this.backdropPath,
      overview: data.overview.present ? data.overview.value : this.overview,
      releaseDate:
          data.releaseDate.present ? data.releaseDate.value : this.releaseDate,
      localPoster:
          data.localPoster.present ? data.localPoster.value : this.localPoster,
      localBackdrop: data.localBackdrop.present
          ? data.localBackdrop.value
          : this.localBackdrop,
      voteAverage:
          data.voteAverage.present ? data.voteAverage.value : this.voteAverage,
      isTrending:
          data.isTrending.present ? data.isTrending.value : this.isTrending,
      isNowPlaying: data.isNowPlaying.present
          ? data.isNowPlaying.value
          : this.isNowPlaying,
      isBookmarked: data.isBookmarked.present
          ? data.isBookmarked.value
          : this.isBookmarked,
      isUpcoming:
          data.isUpcoming.present ? data.isUpcoming.value : this.isUpcoming,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovieRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('posterPath: $posterPath, ')
          ..write('backdropPath: $backdropPath, ')
          ..write('overview: $overview, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('localPoster: $localPoster, ')
          ..write('localBackdrop: $localBackdrop, ')
          ..write('voteAverage: $voteAverage, ')
          ..write('isTrending: $isTrending, ')
          ..write('isNowPlaying: $isNowPlaying, ')
          ..write('isBookmarked: $isBookmarked, ')
          ..write('isUpcoming: $isUpcoming')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      title,
      posterPath,
      backdropPath,
      overview,
      releaseDate,
      localPoster,
      localBackdrop,
      voteAverage,
      isTrending,
      isNowPlaying,
      isBookmarked,
      isUpcoming);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovieRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.posterPath == this.posterPath &&
          other.backdropPath == this.backdropPath &&
          other.overview == this.overview &&
          other.releaseDate == this.releaseDate &&
          other.localPoster == this.localPoster &&
          other.localBackdrop == this.localBackdrop &&
          other.voteAverage == this.voteAverage &&
          other.isTrending == this.isTrending &&
          other.isNowPlaying == this.isNowPlaying &&
          other.isBookmarked == this.isBookmarked &&
          other.isUpcoming == this.isUpcoming);
}

class MoviesCompanion extends UpdateCompanion<MovieRow> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> posterPath;
  final Value<String?> backdropPath;
  final Value<String> overview;
  final Value<String?> releaseDate;
  final Value<String?> localPoster;
  final Value<String?> localBackdrop;
  final Value<double?> voteAverage;
  final Value<bool> isTrending;
  final Value<bool> isNowPlaying;
  final Value<bool> isBookmarked;
  final Value<bool> isUpcoming;
  const MoviesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.posterPath = const Value.absent(),
    this.backdropPath = const Value.absent(),
    this.overview = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.localPoster = const Value.absent(),
    this.localBackdrop = const Value.absent(),
    this.voteAverage = const Value.absent(),
    this.isTrending = const Value.absent(),
    this.isNowPlaying = const Value.absent(),
    this.isBookmarked = const Value.absent(),
    this.isUpcoming = const Value.absent(),
  });
  MoviesCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.posterPath = const Value.absent(),
    this.backdropPath = const Value.absent(),
    this.overview = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.localPoster = const Value.absent(),
    this.localBackdrop = const Value.absent(),
    this.voteAverage = const Value.absent(),
    this.isTrending = const Value.absent(),
    this.isNowPlaying = const Value.absent(),
    this.isBookmarked = const Value.absent(),
    this.isUpcoming = const Value.absent(),
  }) : title = Value(title);
  static Insertable<MovieRow> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? posterPath,
    Expression<String>? backdropPath,
    Expression<String>? overview,
    Expression<String>? releaseDate,
    Expression<String>? localPoster,
    Expression<String>? localBackdrop,
    Expression<double>? voteAverage,
    Expression<bool>? isTrending,
    Expression<bool>? isNowPlaying,
    Expression<bool>? isBookmarked,
    Expression<bool>? isUpcoming,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (posterPath != null) 'poster_path': posterPath,
      if (backdropPath != null) 'backdrop_path': backdropPath,
      if (overview != null) 'overview': overview,
      if (releaseDate != null) 'release_date': releaseDate,
      if (localPoster != null) 'local_poster': localPoster,
      if (localBackdrop != null) 'local_backdrop': localBackdrop,
      if (voteAverage != null) 'vote_average': voteAverage,
      if (isTrending != null) 'is_trending': isTrending,
      if (isNowPlaying != null) 'is_now_playing': isNowPlaying,
      if (isBookmarked != null) 'is_bookmarked': isBookmarked,
      if (isUpcoming != null) 'is_upcoming': isUpcoming,
    });
  }

  MoviesCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<String?>? posterPath,
      Value<String?>? backdropPath,
      Value<String>? overview,
      Value<String?>? releaseDate,
      Value<String?>? localPoster,
      Value<String?>? localBackdrop,
      Value<double?>? voteAverage,
      Value<bool>? isTrending,
      Value<bool>? isNowPlaying,
      Value<bool>? isBookmarked,
      Value<bool>? isUpcoming}) {
    return MoviesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      posterPath: posterPath ?? this.posterPath,
      backdropPath: backdropPath ?? this.backdropPath,
      overview: overview ?? this.overview,
      releaseDate: releaseDate ?? this.releaseDate,
      localPoster: localPoster ?? this.localPoster,
      localBackdrop: localBackdrop ?? this.localBackdrop,
      voteAverage: voteAverage ?? this.voteAverage,
      isTrending: isTrending ?? this.isTrending,
      isNowPlaying: isNowPlaying ?? this.isNowPlaying,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isUpcoming: isUpcoming ?? this.isUpcoming,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (posterPath.present) {
      map['poster_path'] = Variable<String>(posterPath.value);
    }
    if (backdropPath.present) {
      map['backdrop_path'] = Variable<String>(backdropPath.value);
    }
    if (overview.present) {
      map['overview'] = Variable<String>(overview.value);
    }
    if (releaseDate.present) {
      map['release_date'] = Variable<String>(releaseDate.value);
    }
    if (localPoster.present) {
      map['local_poster'] = Variable<String>(localPoster.value);
    }
    if (localBackdrop.present) {
      map['local_backdrop'] = Variable<String>(localBackdrop.value);
    }
    if (voteAverage.present) {
      map['vote_average'] = Variable<double>(voteAverage.value);
    }
    if (isTrending.present) {
      map['is_trending'] = Variable<bool>(isTrending.value);
    }
    if (isNowPlaying.present) {
      map['is_now_playing'] = Variable<bool>(isNowPlaying.value);
    }
    if (isBookmarked.present) {
      map['is_bookmarked'] = Variable<bool>(isBookmarked.value);
    }
    if (isUpcoming.present) {
      map['is_upcoming'] = Variable<bool>(isUpcoming.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoviesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('posterPath: $posterPath, ')
          ..write('backdropPath: $backdropPath, ')
          ..write('overview: $overview, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('localPoster: $localPoster, ')
          ..write('localBackdrop: $localBackdrop, ')
          ..write('voteAverage: $voteAverage, ')
          ..write('isTrending: $isTrending, ')
          ..write('isNowPlaying: $isNowPlaying, ')
          ..write('isBookmarked: $isBookmarked, ')
          ..write('isUpcoming: $isUpcoming')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $MoviesTable movies = $MoviesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [movies];
}

typedef $$MoviesTableCreateCompanionBuilder = MoviesCompanion Function({
  Value<int> id,
  required String title,
  Value<String?> posterPath,
  Value<String?> backdropPath,
  Value<String> overview,
  Value<String?> releaseDate,
  Value<String?> localPoster,
  Value<String?> localBackdrop,
  Value<double?> voteAverage,
  Value<bool> isTrending,
  Value<bool> isNowPlaying,
  Value<bool> isBookmarked,
  Value<bool> isUpcoming,
});
typedef $$MoviesTableUpdateCompanionBuilder = MoviesCompanion Function({
  Value<int> id,
  Value<String> title,
  Value<String?> posterPath,
  Value<String?> backdropPath,
  Value<String> overview,
  Value<String?> releaseDate,
  Value<String?> localPoster,
  Value<String?> localBackdrop,
  Value<double?> voteAverage,
  Value<bool> isTrending,
  Value<bool> isNowPlaying,
  Value<bool> isBookmarked,
  Value<bool> isUpcoming,
});

class $$MoviesTableFilterComposer
    extends Composer<_$AppDatabase, $MoviesTable> {
  $$MoviesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get backdropPath => $composableBuilder(
      column: $table.backdropPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get overview => $composableBuilder(
      column: $table.overview, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localPoster => $composableBuilder(
      column: $table.localPoster, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localBackdrop => $composableBuilder(
      column: $table.localBackdrop, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isTrending => $composableBuilder(
      column: $table.isTrending, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isNowPlaying => $composableBuilder(
      column: $table.isNowPlaying, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isBookmarked => $composableBuilder(
      column: $table.isBookmarked, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isUpcoming => $composableBuilder(
      column: $table.isUpcoming, builder: (column) => ColumnFilters(column));
}

class $$MoviesTableOrderingComposer
    extends Composer<_$AppDatabase, $MoviesTable> {
  $$MoviesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get backdropPath => $composableBuilder(
      column: $table.backdropPath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get overview => $composableBuilder(
      column: $table.overview, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localPoster => $composableBuilder(
      column: $table.localPoster, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localBackdrop => $composableBuilder(
      column: $table.localBackdrop,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isTrending => $composableBuilder(
      column: $table.isTrending, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isNowPlaying => $composableBuilder(
      column: $table.isNowPlaying,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isBookmarked => $composableBuilder(
      column: $table.isBookmarked,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isUpcoming => $composableBuilder(
      column: $table.isUpcoming, builder: (column) => ColumnOrderings(column));
}

class $$MoviesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoviesTable> {
  $$MoviesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => column);

  GeneratedColumn<String> get backdropPath => $composableBuilder(
      column: $table.backdropPath, builder: (column) => column);

  GeneratedColumn<String> get overview =>
      $composableBuilder(column: $table.overview, builder: (column) => column);

  GeneratedColumn<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => column);

  GeneratedColumn<String> get localPoster => $composableBuilder(
      column: $table.localPoster, builder: (column) => column);

  GeneratedColumn<String> get localBackdrop => $composableBuilder(
      column: $table.localBackdrop, builder: (column) => column);

  GeneratedColumn<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => column);

  GeneratedColumn<bool> get isTrending => $composableBuilder(
      column: $table.isTrending, builder: (column) => column);

  GeneratedColumn<bool> get isNowPlaying => $composableBuilder(
      column: $table.isNowPlaying, builder: (column) => column);

  GeneratedColumn<bool> get isBookmarked => $composableBuilder(
      column: $table.isBookmarked, builder: (column) => column);

  GeneratedColumn<bool> get isUpcoming => $composableBuilder(
      column: $table.isUpcoming, builder: (column) => column);
}

class $$MoviesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MoviesTable,
    MovieRow,
    $$MoviesTableFilterComposer,
    $$MoviesTableOrderingComposer,
    $$MoviesTableAnnotationComposer,
    $$MoviesTableCreateCompanionBuilder,
    $$MoviesTableUpdateCompanionBuilder,
    (MovieRow, BaseReferences<_$AppDatabase, $MoviesTable, MovieRow>),
    MovieRow,
    PrefetchHooks Function()> {
  $$MoviesTableTableManager(_$AppDatabase db, $MoviesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoviesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoviesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoviesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> posterPath = const Value.absent(),
            Value<String?> backdropPath = const Value.absent(),
            Value<String> overview = const Value.absent(),
            Value<String?> releaseDate = const Value.absent(),
            Value<String?> localPoster = const Value.absent(),
            Value<String?> localBackdrop = const Value.absent(),
            Value<double?> voteAverage = const Value.absent(),
            Value<bool> isTrending = const Value.absent(),
            Value<bool> isNowPlaying = const Value.absent(),
            Value<bool> isBookmarked = const Value.absent(),
            Value<bool> isUpcoming = const Value.absent(),
          }) =>
              MoviesCompanion(
            id: id,
            title: title,
            posterPath: posterPath,
            backdropPath: backdropPath,
            overview: overview,
            releaseDate: releaseDate,
            localPoster: localPoster,
            localBackdrop: localBackdrop,
            voteAverage: voteAverage,
            isTrending: isTrending,
            isNowPlaying: isNowPlaying,
            isBookmarked: isBookmarked,
            isUpcoming: isUpcoming,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            Value<String?> posterPath = const Value.absent(),
            Value<String?> backdropPath = const Value.absent(),
            Value<String> overview = const Value.absent(),
            Value<String?> releaseDate = const Value.absent(),
            Value<String?> localPoster = const Value.absent(),
            Value<String?> localBackdrop = const Value.absent(),
            Value<double?> voteAverage = const Value.absent(),
            Value<bool> isTrending = const Value.absent(),
            Value<bool> isNowPlaying = const Value.absent(),
            Value<bool> isBookmarked = const Value.absent(),
            Value<bool> isUpcoming = const Value.absent(),
          }) =>
              MoviesCompanion.insert(
            id: id,
            title: title,
            posterPath: posterPath,
            backdropPath: backdropPath,
            overview: overview,
            releaseDate: releaseDate,
            localPoster: localPoster,
            localBackdrop: localBackdrop,
            voteAverage: voteAverage,
            isTrending: isTrending,
            isNowPlaying: isNowPlaying,
            isBookmarked: isBookmarked,
            isUpcoming: isUpcoming,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$MoviesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MoviesTable,
    MovieRow,
    $$MoviesTableFilterComposer,
    $$MoviesTableOrderingComposer,
    $$MoviesTableAnnotationComposer,
    $$MoviesTableCreateCompanionBuilder,
    $$MoviesTableUpdateCompanionBuilder,
    (MovieRow, BaseReferences<_$AppDatabase, $MoviesTable, MovieRow>),
    MovieRow,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$MoviesTableTableManager get movies =>
      $$MoviesTableTableManager(_db, _db.movies);
}
