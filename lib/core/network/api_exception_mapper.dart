import 'package:bmoni_app/core/error/failures.dart';
import 'package:dio/dio.dart';

/// Maps Dio transport errors and this API's error envelope
/// ({ error: { code, message } }) into typed Failures.
///
/// Handles the universal cases (no connection, validation, unknown server
/// error). Feature-specific codes are supplied by the caller via [onCode],
/// so core never needs to know about any feature's domain.
Failure mapDioException(
  DioException e, {
  Failure? Function(String code, String? message)? onCode,
}) {
  final res = e.response;
  // No response at all => timeout / connection error.
  if (res == null) return const NetworkFailure();

  String? code;
  String? message;
  final data = res.data;
  if (data is Map && data['error'] is Map) {
    final error = data['error'] as Map;
    code = error['code'] as String?;
    message = error['message'] as String?;
  }

  // Give the feature first pass at its own codes.
  if (code != null) {
    final mapped = onCode?.call(code, message);
    if (mapped != null) return mapped;
  }

  return switch (code) {
    'VALIDATION_ERROR' => ValidationFailure(message ?? 'Invalid request.'),
    _ => ServerFailure(message ?? 'Something went wrong. Please try again.'),
  };
}
