import 'package:dio/dio.dart';

/// Run with: --dart-define=PROXY_URL=https://your-proxy
const proxyUrl = String.fromEnvironment('PROXY_URL');

Dio buildDio() => Dio(BaseOptions(
      baseUrl: proxyUrl,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 20),
    ));
