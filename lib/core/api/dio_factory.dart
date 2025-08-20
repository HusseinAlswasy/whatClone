// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:gowa_elmanhag_flutter/core/helpers/shared_prefs_keys.dart';
// import 'package:gowa_elmanhag_flutter/core/helpers/storage_helper.dart';
// import 'package:pretty_dio_logger/pretty_dio_logger.dart';

// /// Provides a singleton Dio instance configured with headers and logging.
// class DioFactory {
//   DioFactory._();

//   static Dio? _dio;
//   static bool _isInitialized = false;

//   /// Returns a configured Dio instance with headers and logging.
//   static Future<Dio> getDio() async {
//     const Duration timeOut = Duration(seconds: 15);

//     if (_dio == null || !_isInitialized) {
//       _dio = Dio();
//       _dio!
//         ..options.connectTimeout = timeOut
//         ..options.receiveTimeout = timeOut;

//       await _addDioHeaders();
//       _addDioInterceptor();
//       _isInitialized = true;
//     }
//     return _dio!;
//   }

//   /// Sets default headers including token and language.
//   static Future<void> _addDioHeaders() async {
//     final String userToken = await StorageHelper.getSecuredString(
//       SharedPrefsKeys.tokenKey,
//     );
//     final String language = await StorageHelper.getSecuredString(
//       SharedPrefsKeys.languageKey,
//     );
//     _dio?.options.headers = {
//       'Accept': 'application/json',
//       'Content-Type': 'application/json',
//       "Accept-Language": language ?? "en",
//       'Authorization': 'Bearer $userToken',
//     };
//     debugPrint("Initial Dio headers set: ${_dio?.options.headers}");
//   }

//   /// Updates the Authorization token in headers after login.
//   static Future<void> setTokenIntoHeaderAfterLogin(String token) async {
//     final String language = await StorageHelper.getSecuredString(
//       SharedPrefsKeys.languageKey,
//     );
//     _dio?.options.headers = {
//       'Accept': 'application/json',
//       'Authorization': 'Bearer $token',
//       'Content-Type': 'application/json',
//       "Accept-Language": language ?? "en",
//     };
//     debugPrint("Token has been set into header after login");
//   }

//   /// Adds logging interceptor for requests and responses.
//   static void _addDioInterceptor() {
//     _dio?.interceptors.add(
//       PrettyDioLogger(
//         requestBody: true,
//         requestHeader: true,
//         responseHeader: true,
//       ),
//     );
//   }
// }
