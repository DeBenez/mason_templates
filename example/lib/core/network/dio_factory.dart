import 'package:dio/dio.dart';

Dio createDio() {
  const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com',
  );

  return Dio(BaseOptions(baseUrl: apiBaseUrl));
}
