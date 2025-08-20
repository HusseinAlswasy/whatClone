// import 'package:dio/dio.dart';

// /// Base class for failures.
// abstract class Failure {
//   final String error;
//   const Failure({required this.error});
// }

// /// Represents server-related failures.
// class ServerFailure extends Failure {
//   ServerFailure({required super.error});

//   /// Creates a [ServerFailure] from a DioException.
//   factory ServerFailure.fromDioException(DioException error) {
//     switch (error.type) {
//       case DioExceptionType.badCertificate:
//       case DioExceptionType.badResponse:
//         return ServerFailure.fromResponse(
//           error.response?.statusCode ?? 0,
//           error.response?.data,
//         );
//       case DioExceptionType.receiveTimeout:
//         return ServerFailure(error: 'Server error');
//       case DioExceptionType.cancel:
//       case DioExceptionType.connectionError:
//       case DioExceptionType.sendTimeout:
//       case DioExceptionType.connectionTimeout:
//         return ServerFailure(error: 'Please check the internet and try again');
//       case DioExceptionType.unknown:
//         return ServerFailure(error: 'Unknown error');
//     }
//   }

//   /// Creates a [ServerFailure] from a response body and status code.
//   factory ServerFailure.fromResponse(
//     int statusCode,
//     dynamic errorResponseBody,
//   ) {
//     if (statusCode >= 400 && statusCode <= 410 && statusCode != 404) {
//       return ServerFailure(
//         error:
//             errorResponseBody?["message"] ??
//             'There was an error, Please try again',
//       );
//     } else if (statusCode == 404) {
//       return ServerFailure(
//         error: errorResponseBody?['message'] ?? 'Not found, Please try again',
//       );
//     } else if (statusCode == 500) {
//       return ServerFailure(error: 'Server error');
//     } else {
//       return ServerFailure(
//         error: errorResponseBody?["errors"] != null
//             ? parseErrorResponse(errorResponseBody as Map<String, dynamic>)
//             : 'There was an error, Please try again',
//       );
//     }
//   }
// }

// /// Parses error messages from a response map.
// String parseErrorResponse(Map<String, dynamic> errorResponse) {
//   final errors = errorResponse['errors'] as Map<String, dynamic>? ?? {};
//   final errorMessages = errors.values.expand((messages) => messages).join('\n');
//   return errorMessages;
// }

// /// Represents cache-related failures.
// class CacheFailure extends Failure {
//   CacheFailure({required super.error});

//   /// Creates a [CacheFailure] from an exception.
//   factory CacheFailure.fromException(Exception error) {
//     return CacheFailure(error: error.toString());
//   }
// }
