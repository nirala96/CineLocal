import 'package:freezed_annotation/freezed_annotation.dart';
part 'movie.freezed.dart';
part 'movie.g.dart';

@freezed
abstract class Movie with _$Movie {
  const factory Movie({
    required int id,
    @Default('') String title,
    @JsonKey(name:'poster_path') String? posterPath,
    @JsonKey(name:'backdrop_path') String? backdropPath,
    @Default('') String overview,
    @JsonKey(name:'release_date') String? releaseDate,
    @JsonKey(name:'vote_average') double? voteAverage,
     String? localPoster,
    String? localBackdrop,
  }) = _Movie;

  factory Movie.fromJson(Map<String, dynamic> json) => _$MovieFromJson(json);
}
