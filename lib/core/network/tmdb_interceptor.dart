import 'package:dio/dio.dart';
import '../env/app_config.dart';

class TmdbAuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final qp = Map<String, dynamic>.from(options.queryParameters);
    qp['api_key'] = AppConfig.apiKey;
    options.queryParameters = qp;
    super.onRequest(options, handler);
  }
}
