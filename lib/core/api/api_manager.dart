// import 'package:dio/dio.dart';

// /// ApiManager handles HTTP requests using Dio.
// /// It provides methods for GET, POST, DELETE, and PATCH requests.
// class ApiManager {
//   /// Creates an ApiManager with a configured Dio instance.
//   ApiManager({required this.dio});

//   final Dio dio;

//   /// The base URL for all API requests.
//   static const String baseUrl = 'https://api.example.com/';

//   /// Sends a POST request to the specified [endPoint] with [data].
//   Future<Response> post({
//     required String endPoint,
//     required Map<String, dynamic> data,
//   }) async {
//     final response = await dio.post(baseUrl + endPoint, data: data);

//     return response;
//   }

//   /// Sends a GET request to the specified [endPoint].
//   Future<Response> get({required String endPoint}) async {
//     final response = await dio.get(baseUrl + endPoint);
//     return response;
//   }

//   /// Sends a DELETE request to the specified [endPoint].
//   Future<Response> delete({required String endPoint}) async {
//     final response = await dio.delete(baseUrl + endPoint);

//     return response;
//   }

//   /// Sends a PATCH request to the specified [endPoint] with [data].
//   Future<Response> patch({
//     required String endPoint,
//     required Map<String, dynamic> data,
//   }) async {
//     final response = await dio.patch(baseUrl + endPoint, data: data);

//     return response;
//   }
// }
