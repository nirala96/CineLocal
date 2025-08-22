import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'tmdb_interceptor.dart';
import '../env/app_config.dart';

Dio buildDio() {
  final dio = Dio(BaseOptions(baseUrl: 'https://api.themoviedb.org/3'));

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        options.queryParameters['api_key'] = dotenv.env['TMDB_API_KEY'];
        return handler.next(options);
      },
    ),
  );

  return dio;
}

