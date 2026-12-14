import 'package:dio/dio.dart';

import '../constants/app_constants.dart';

/// Dio wired to [adapter]. In this app the adapter is the mock server; a
/// real backend would only need a different adapter and base URL.
Dio buildDio(HttpClientAdapter adapter) {
  return Dio(
    BaseOptions(
      baseUrl: AppConstants.mockBaseUrl,
      responseType: ResponseType.json,
    ),
  )..httpClientAdapter = adapter;
}
