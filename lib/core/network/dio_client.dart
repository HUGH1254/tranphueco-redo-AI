import 'package:dio/dio.dart';

final dioProvider = Dio(
  BaseOptions(
    baseUrl: 'https://tp-api-staging.innotechdemo.online',
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
    headers: {
      'latitude': '',
      'longitude': '',
      'version': '',
    },
  ),
)..interceptors.add(LogInterceptor(
    request: true,
    requestHeader: true,
    requestBody: true,
    responseHeader: true,
    responseBody: true,
    error: true,
  ));
