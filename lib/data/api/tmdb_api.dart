import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import '../../data/models/movie.dart';
part 'tmdb_api.g.dart';

@RestApi()
abstract class TmdbApi {
  factory TmdbApi(Dio dio) = _TmdbApi;

  @GET('/trending/movie/day')
  Future<_MovieListResponse> trending(@Query('page') int page);

  @GET('/movie/now_playing')
  Future<_MovieListResponse> nowPlaying(@Query('page') int page);

  @GET('/search/movie')
  Future<_MovieListResponse> search(@Query('query') String query, @Query('page') int page);

  @GET('/movie/upcoming')
  Future<_MovieListResponse> upcoming(@Query('page') int page);

  @GET('/movie/{id}')
  Future<Movie> movieDetails(@Path('id') int id);
}

class _MovieListResponse {
  final List<Movie> results;
  _MovieListResponse({required this.results});
  factory _MovieListResponse.fromJson(Map<String, dynamic> json) =>
      _MovieListResponse(results: (json['results'] as List).map((e) => Movie.fromJson(e)).toList());
  Map<String, dynamic> toJson() => {'results': results.map((e) => e.toJson()).toList()};
}
