import 'package:freezed_annotation/freezed_annotation.dart';

part 'xf_api_exception.freezed.dart';

/// Typed failure for PriceFRAME and xFRAME Ai Agent HTTP calls.
@freezed
class XfApiException with _$XfApiException implements Exception {
  const factory XfApiException.unauthorized({String? message}) =
      XfApiUnauthorized;

  const factory XfApiException.forbidden({String? message}) = XfApiForbidden;

  const factory XfApiException.notFound({String? message}) = XfApiNotFound;

  const factory XfApiException.conflict({String? message}) = XfApiConflict;

  const factory XfApiException.validation({
    String? message,
    Map<String, List<String>>? fieldErrors,
  }) = XfApiValidation;

  const factory XfApiException.network({String? message}) = XfApiNetwork;

  const factory XfApiException.server({
    int? statusCode,
    String? message,
  }) = XfApiServer;

  const factory XfApiException.unknown({String? message}) = XfApiUnknown;
}
