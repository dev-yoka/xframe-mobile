import 'package:dio/dio.dart';
import 'package:xframe_mobile/api/xf_api_exception.dart';

/// Maps [DioException] to [XfApiException] using common PriceFRAME / agent shapes.
XfApiException mapDioToXfApiException(DioException error) {
  final status = error.response?.statusCode;
  final data = error.response?.data;
  final message = _extractMessage(data) ?? error.message;

  if (error.type == DioExceptionType.connectionError ||
      error.type == DioExceptionType.connectionTimeout ||
      error.type == DioExceptionType.receiveTimeout ||
      error.type == DioExceptionType.sendTimeout) {
    return XfApiException.network(message: message);
  }

  switch (status) {
    case 401:
      return XfApiException.unauthorized(message: message);
    case 403:
      return XfApiException.forbidden(message: message);
    case 404:
      return XfApiException.notFound(message: message);
    case 409:
      return XfApiException.conflict(message: message);
    case 422:
      return XfApiException.validation(
        message: message,
        fieldErrors: _extractFieldErrors(data),
      );
    case final int code? when code >= 500:
      return XfApiException.server(statusCode: code, message: message);
    default:
      return XfApiException.unknown(message: message);
  }
}

String? _extractMessage(Object? data) {
  if (data is Map) {
    final message = data['message'];
    if (message is String && message.isNotEmpty) {
      return message;
    }
    final error = data['error'];
    if (error is String && error.isNotEmpty) {
      return error;
    }
  }
  return null;
}

Map<String, List<String>>? _extractFieldErrors(Object? data) {
  if (data is! Map) {
    return null;
  }
  final errors = data['errors'];
  if (errors is! Map) {
    return null;
  }
  final result = <String, List<String>>{};
  for (final entry in errors.entries) {
    final key = entry.key.toString();
    final value = entry.value;
    if (value is List) {
      result[key] = value.map((e) => e.toString()).toList();
    } else if (value is String) {
      result[key] = [value];
    }
  }
  return result.isEmpty ? null : result;
}
