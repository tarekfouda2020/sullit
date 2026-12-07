import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_tdd/core/http/generic_http/api_names.dart';

import '../errors/failures.dart';

/// Reads plain values out of the Firebase Realtime Database over REST.
///
/// Realtime database shape:
/// ```
/// {
///   "location": { "iq_key": "MY_KEY" }
/// }
/// ```
class FirebaseRtdbHelper {
  FirebaseRtdbHelper._();

  static FirebaseRtdbHelper instance = FirebaseRtdbHelper._();

  final Dio _dio = Dio(BaseOptions(
    baseUrl: ApiNames.firebaseRtdbUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ))..interceptors.add(LogInterceptor(
      responseBody: true,
      requestBody: true,
      responseHeader: true,
      error: true,
      request: true,
      requestHeader: true,
      logPrint: (data) => log(
        data.toString(),
      )));

  /// `location/iq_key` — the LocationIQ key that can be swapped remotely.
  /// Left on any failure; the caller keeps the bundled key in that case.
  Future<Either<Failure, String>> getLocationIqKey() async {
    try {
      final response = await _dio.get<dynamic>(ApiNames.rtdbLocationIqKeyPath);
      final value = response.data;
      if (response.statusCode == 200 && value is String && value.trim().isNotEmpty) {
        return Right(value.trim());
      }
      log("rtdb iq_key missing or not a string => $value");
      return Left(CustomFailure());
    } catch (e, s) {
      log("rtdb iq_key error: $e\n$s");
      return Left(CustomFailure());
    }
  }
}
