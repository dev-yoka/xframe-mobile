// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'xf_api_exception.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$XfApiException {
  String? get message => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) unauthorized,
    required TResult Function(String? message) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(String? message) conflict,
    required TResult Function(
            String? message, Map<String, List<String>>? fieldErrors)
        validation,
    required TResult Function(String? message) network,
    required TResult Function(int? statusCode, String? message) server,
    required TResult Function(String? message) unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String? message)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(String? message)? conflict,
    TResult? Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult? Function(String? message)? network,
    TResult? Function(int? statusCode, String? message)? server,
    TResult? Function(String? message)? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? unauthorized,
    TResult Function(String? message)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(String? message)? conflict,
    TResult Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult Function(String? message)? network,
    TResult Function(int? statusCode, String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(XfApiUnauthorized value) unauthorized,
    required TResult Function(XfApiForbidden value) forbidden,
    required TResult Function(XfApiNotFound value) notFound,
    required TResult Function(XfApiConflict value) conflict,
    required TResult Function(XfApiValidation value) validation,
    required TResult Function(XfApiNetwork value) network,
    required TResult Function(XfApiServer value) server,
    required TResult Function(XfApiUnknown value) unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(XfApiUnauthorized value)? unauthorized,
    TResult? Function(XfApiForbidden value)? forbidden,
    TResult? Function(XfApiNotFound value)? notFound,
    TResult? Function(XfApiConflict value)? conflict,
    TResult? Function(XfApiValidation value)? validation,
    TResult? Function(XfApiNetwork value)? network,
    TResult? Function(XfApiServer value)? server,
    TResult? Function(XfApiUnknown value)? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(XfApiUnauthorized value)? unauthorized,
    TResult Function(XfApiForbidden value)? forbidden,
    TResult Function(XfApiNotFound value)? notFound,
    TResult Function(XfApiConflict value)? conflict,
    TResult Function(XfApiValidation value)? validation,
    TResult Function(XfApiNetwork value)? network,
    TResult Function(XfApiServer value)? server,
    TResult Function(XfApiUnknown value)? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $XfApiExceptionCopyWith<XfApiException> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $XfApiExceptionCopyWith<$Res> {
  factory $XfApiExceptionCopyWith(
          XfApiException value, $Res Function(XfApiException) then) =
      _$XfApiExceptionCopyWithImpl<$Res, XfApiException>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$XfApiExceptionCopyWithImpl<$Res, $Val extends XfApiException>
    implements $XfApiExceptionCopyWith<$Res> {
  _$XfApiExceptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$XfApiUnauthorizedImplCopyWith<$Res>
    implements $XfApiExceptionCopyWith<$Res> {
  factory _$$XfApiUnauthorizedImplCopyWith(_$XfApiUnauthorizedImpl value,
          $Res Function(_$XfApiUnauthorizedImpl) then) =
      __$$XfApiUnauthorizedImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$XfApiUnauthorizedImplCopyWithImpl<$Res>
    extends _$XfApiExceptionCopyWithImpl<$Res, _$XfApiUnauthorizedImpl>
    implements _$$XfApiUnauthorizedImplCopyWith<$Res> {
  __$$XfApiUnauthorizedImplCopyWithImpl(_$XfApiUnauthorizedImpl _value,
      $Res Function(_$XfApiUnauthorizedImpl) _then)
      : super(_value, _then);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$XfApiUnauthorizedImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$XfApiUnauthorizedImpl implements XfApiUnauthorized {
  const _$XfApiUnauthorizedImpl({this.message});

  @override
  final String? message;

  @override
  String toString() {
    return 'XfApiException.unauthorized(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$XfApiUnauthorizedImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$XfApiUnauthorizedImplCopyWith<_$XfApiUnauthorizedImpl> get copyWith =>
      __$$XfApiUnauthorizedImplCopyWithImpl<_$XfApiUnauthorizedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) unauthorized,
    required TResult Function(String? message) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(String? message) conflict,
    required TResult Function(
            String? message, Map<String, List<String>>? fieldErrors)
        validation,
    required TResult Function(String? message) network,
    required TResult Function(int? statusCode, String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return unauthorized(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String? message)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(String? message)? conflict,
    TResult? Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult? Function(String? message)? network,
    TResult? Function(int? statusCode, String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return unauthorized?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? unauthorized,
    TResult Function(String? message)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(String? message)? conflict,
    TResult Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult Function(String? message)? network,
    TResult Function(int? statusCode, String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (unauthorized != null) {
      return unauthorized(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(XfApiUnauthorized value) unauthorized,
    required TResult Function(XfApiForbidden value) forbidden,
    required TResult Function(XfApiNotFound value) notFound,
    required TResult Function(XfApiConflict value) conflict,
    required TResult Function(XfApiValidation value) validation,
    required TResult Function(XfApiNetwork value) network,
    required TResult Function(XfApiServer value) server,
    required TResult Function(XfApiUnknown value) unknown,
  }) {
    return unauthorized(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(XfApiUnauthorized value)? unauthorized,
    TResult? Function(XfApiForbidden value)? forbidden,
    TResult? Function(XfApiNotFound value)? notFound,
    TResult? Function(XfApiConflict value)? conflict,
    TResult? Function(XfApiValidation value)? validation,
    TResult? Function(XfApiNetwork value)? network,
    TResult? Function(XfApiServer value)? server,
    TResult? Function(XfApiUnknown value)? unknown,
  }) {
    return unauthorized?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(XfApiUnauthorized value)? unauthorized,
    TResult Function(XfApiForbidden value)? forbidden,
    TResult Function(XfApiNotFound value)? notFound,
    TResult Function(XfApiConflict value)? conflict,
    TResult Function(XfApiValidation value)? validation,
    TResult Function(XfApiNetwork value)? network,
    TResult Function(XfApiServer value)? server,
    TResult Function(XfApiUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (unauthorized != null) {
      return unauthorized(this);
    }
    return orElse();
  }
}

abstract class XfApiUnauthorized implements XfApiException {
  const factory XfApiUnauthorized({final String? message}) =
      _$XfApiUnauthorizedImpl;

  @override
  String? get message;

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$XfApiUnauthorizedImplCopyWith<_$XfApiUnauthorizedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$XfApiForbiddenImplCopyWith<$Res>
    implements $XfApiExceptionCopyWith<$Res> {
  factory _$$XfApiForbiddenImplCopyWith(_$XfApiForbiddenImpl value,
          $Res Function(_$XfApiForbiddenImpl) then) =
      __$$XfApiForbiddenImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$XfApiForbiddenImplCopyWithImpl<$Res>
    extends _$XfApiExceptionCopyWithImpl<$Res, _$XfApiForbiddenImpl>
    implements _$$XfApiForbiddenImplCopyWith<$Res> {
  __$$XfApiForbiddenImplCopyWithImpl(
      _$XfApiForbiddenImpl _value, $Res Function(_$XfApiForbiddenImpl) _then)
      : super(_value, _then);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$XfApiForbiddenImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$XfApiForbiddenImpl implements XfApiForbidden {
  const _$XfApiForbiddenImpl({this.message});

  @override
  final String? message;

  @override
  String toString() {
    return 'XfApiException.forbidden(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$XfApiForbiddenImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$XfApiForbiddenImplCopyWith<_$XfApiForbiddenImpl> get copyWith =>
      __$$XfApiForbiddenImplCopyWithImpl<_$XfApiForbiddenImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) unauthorized,
    required TResult Function(String? message) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(String? message) conflict,
    required TResult Function(
            String? message, Map<String, List<String>>? fieldErrors)
        validation,
    required TResult Function(String? message) network,
    required TResult Function(int? statusCode, String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return forbidden(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String? message)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(String? message)? conflict,
    TResult? Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult? Function(String? message)? network,
    TResult? Function(int? statusCode, String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return forbidden?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? unauthorized,
    TResult Function(String? message)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(String? message)? conflict,
    TResult Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult Function(String? message)? network,
    TResult Function(int? statusCode, String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (forbidden != null) {
      return forbidden(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(XfApiUnauthorized value) unauthorized,
    required TResult Function(XfApiForbidden value) forbidden,
    required TResult Function(XfApiNotFound value) notFound,
    required TResult Function(XfApiConflict value) conflict,
    required TResult Function(XfApiValidation value) validation,
    required TResult Function(XfApiNetwork value) network,
    required TResult Function(XfApiServer value) server,
    required TResult Function(XfApiUnknown value) unknown,
  }) {
    return forbidden(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(XfApiUnauthorized value)? unauthorized,
    TResult? Function(XfApiForbidden value)? forbidden,
    TResult? Function(XfApiNotFound value)? notFound,
    TResult? Function(XfApiConflict value)? conflict,
    TResult? Function(XfApiValidation value)? validation,
    TResult? Function(XfApiNetwork value)? network,
    TResult? Function(XfApiServer value)? server,
    TResult? Function(XfApiUnknown value)? unknown,
  }) {
    return forbidden?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(XfApiUnauthorized value)? unauthorized,
    TResult Function(XfApiForbidden value)? forbidden,
    TResult Function(XfApiNotFound value)? notFound,
    TResult Function(XfApiConflict value)? conflict,
    TResult Function(XfApiValidation value)? validation,
    TResult Function(XfApiNetwork value)? network,
    TResult Function(XfApiServer value)? server,
    TResult Function(XfApiUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (forbidden != null) {
      return forbidden(this);
    }
    return orElse();
  }
}

abstract class XfApiForbidden implements XfApiException {
  const factory XfApiForbidden({final String? message}) = _$XfApiForbiddenImpl;

  @override
  String? get message;

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$XfApiForbiddenImplCopyWith<_$XfApiForbiddenImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$XfApiNotFoundImplCopyWith<$Res>
    implements $XfApiExceptionCopyWith<$Res> {
  factory _$$XfApiNotFoundImplCopyWith(
          _$XfApiNotFoundImpl value, $Res Function(_$XfApiNotFoundImpl) then) =
      __$$XfApiNotFoundImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$XfApiNotFoundImplCopyWithImpl<$Res>
    extends _$XfApiExceptionCopyWithImpl<$Res, _$XfApiNotFoundImpl>
    implements _$$XfApiNotFoundImplCopyWith<$Res> {
  __$$XfApiNotFoundImplCopyWithImpl(
      _$XfApiNotFoundImpl _value, $Res Function(_$XfApiNotFoundImpl) _then)
      : super(_value, _then);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$XfApiNotFoundImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$XfApiNotFoundImpl implements XfApiNotFound {
  const _$XfApiNotFoundImpl({this.message});

  @override
  final String? message;

  @override
  String toString() {
    return 'XfApiException.notFound(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$XfApiNotFoundImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$XfApiNotFoundImplCopyWith<_$XfApiNotFoundImpl> get copyWith =>
      __$$XfApiNotFoundImplCopyWithImpl<_$XfApiNotFoundImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) unauthorized,
    required TResult Function(String? message) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(String? message) conflict,
    required TResult Function(
            String? message, Map<String, List<String>>? fieldErrors)
        validation,
    required TResult Function(String? message) network,
    required TResult Function(int? statusCode, String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return notFound(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String? message)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(String? message)? conflict,
    TResult? Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult? Function(String? message)? network,
    TResult? Function(int? statusCode, String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return notFound?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? unauthorized,
    TResult Function(String? message)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(String? message)? conflict,
    TResult Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult Function(String? message)? network,
    TResult Function(int? statusCode, String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(XfApiUnauthorized value) unauthorized,
    required TResult Function(XfApiForbidden value) forbidden,
    required TResult Function(XfApiNotFound value) notFound,
    required TResult Function(XfApiConflict value) conflict,
    required TResult Function(XfApiValidation value) validation,
    required TResult Function(XfApiNetwork value) network,
    required TResult Function(XfApiServer value) server,
    required TResult Function(XfApiUnknown value) unknown,
  }) {
    return notFound(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(XfApiUnauthorized value)? unauthorized,
    TResult? Function(XfApiForbidden value)? forbidden,
    TResult? Function(XfApiNotFound value)? notFound,
    TResult? Function(XfApiConflict value)? conflict,
    TResult? Function(XfApiValidation value)? validation,
    TResult? Function(XfApiNetwork value)? network,
    TResult? Function(XfApiServer value)? server,
    TResult? Function(XfApiUnknown value)? unknown,
  }) {
    return notFound?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(XfApiUnauthorized value)? unauthorized,
    TResult Function(XfApiForbidden value)? forbidden,
    TResult Function(XfApiNotFound value)? notFound,
    TResult Function(XfApiConflict value)? conflict,
    TResult Function(XfApiValidation value)? validation,
    TResult Function(XfApiNetwork value)? network,
    TResult Function(XfApiServer value)? server,
    TResult Function(XfApiUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(this);
    }
    return orElse();
  }
}

abstract class XfApiNotFound implements XfApiException {
  const factory XfApiNotFound({final String? message}) = _$XfApiNotFoundImpl;

  @override
  String? get message;

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$XfApiNotFoundImplCopyWith<_$XfApiNotFoundImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$XfApiConflictImplCopyWith<$Res>
    implements $XfApiExceptionCopyWith<$Res> {
  factory _$$XfApiConflictImplCopyWith(
          _$XfApiConflictImpl value, $Res Function(_$XfApiConflictImpl) then) =
      __$$XfApiConflictImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$XfApiConflictImplCopyWithImpl<$Res>
    extends _$XfApiExceptionCopyWithImpl<$Res, _$XfApiConflictImpl>
    implements _$$XfApiConflictImplCopyWith<$Res> {
  __$$XfApiConflictImplCopyWithImpl(
      _$XfApiConflictImpl _value, $Res Function(_$XfApiConflictImpl) _then)
      : super(_value, _then);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$XfApiConflictImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$XfApiConflictImpl implements XfApiConflict {
  const _$XfApiConflictImpl({this.message});

  @override
  final String? message;

  @override
  String toString() {
    return 'XfApiException.conflict(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$XfApiConflictImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$XfApiConflictImplCopyWith<_$XfApiConflictImpl> get copyWith =>
      __$$XfApiConflictImplCopyWithImpl<_$XfApiConflictImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) unauthorized,
    required TResult Function(String? message) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(String? message) conflict,
    required TResult Function(
            String? message, Map<String, List<String>>? fieldErrors)
        validation,
    required TResult Function(String? message) network,
    required TResult Function(int? statusCode, String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return conflict(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String? message)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(String? message)? conflict,
    TResult? Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult? Function(String? message)? network,
    TResult? Function(int? statusCode, String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return conflict?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? unauthorized,
    TResult Function(String? message)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(String? message)? conflict,
    TResult Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult Function(String? message)? network,
    TResult Function(int? statusCode, String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (conflict != null) {
      return conflict(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(XfApiUnauthorized value) unauthorized,
    required TResult Function(XfApiForbidden value) forbidden,
    required TResult Function(XfApiNotFound value) notFound,
    required TResult Function(XfApiConflict value) conflict,
    required TResult Function(XfApiValidation value) validation,
    required TResult Function(XfApiNetwork value) network,
    required TResult Function(XfApiServer value) server,
    required TResult Function(XfApiUnknown value) unknown,
  }) {
    return conflict(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(XfApiUnauthorized value)? unauthorized,
    TResult? Function(XfApiForbidden value)? forbidden,
    TResult? Function(XfApiNotFound value)? notFound,
    TResult? Function(XfApiConflict value)? conflict,
    TResult? Function(XfApiValidation value)? validation,
    TResult? Function(XfApiNetwork value)? network,
    TResult? Function(XfApiServer value)? server,
    TResult? Function(XfApiUnknown value)? unknown,
  }) {
    return conflict?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(XfApiUnauthorized value)? unauthorized,
    TResult Function(XfApiForbidden value)? forbidden,
    TResult Function(XfApiNotFound value)? notFound,
    TResult Function(XfApiConflict value)? conflict,
    TResult Function(XfApiValidation value)? validation,
    TResult Function(XfApiNetwork value)? network,
    TResult Function(XfApiServer value)? server,
    TResult Function(XfApiUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (conflict != null) {
      return conflict(this);
    }
    return orElse();
  }
}

abstract class XfApiConflict implements XfApiException {
  const factory XfApiConflict({final String? message}) = _$XfApiConflictImpl;

  @override
  String? get message;

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$XfApiConflictImplCopyWith<_$XfApiConflictImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$XfApiValidationImplCopyWith<$Res>
    implements $XfApiExceptionCopyWith<$Res> {
  factory _$$XfApiValidationImplCopyWith(_$XfApiValidationImpl value,
          $Res Function(_$XfApiValidationImpl) then) =
      __$$XfApiValidationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, Map<String, List<String>>? fieldErrors});
}

/// @nodoc
class __$$XfApiValidationImplCopyWithImpl<$Res>
    extends _$XfApiExceptionCopyWithImpl<$Res, _$XfApiValidationImpl>
    implements _$$XfApiValidationImplCopyWith<$Res> {
  __$$XfApiValidationImplCopyWithImpl(
      _$XfApiValidationImpl _value, $Res Function(_$XfApiValidationImpl) _then)
      : super(_value, _then);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? fieldErrors = freezed,
  }) {
    return _then(_$XfApiValidationImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      fieldErrors: freezed == fieldErrors
          ? _value._fieldErrors
          : fieldErrors // ignore: cast_nullable_to_non_nullable
              as Map<String, List<String>>?,
    ));
  }
}

/// @nodoc

class _$XfApiValidationImpl implements XfApiValidation {
  const _$XfApiValidationImpl(
      {this.message, final Map<String, List<String>>? fieldErrors})
      : _fieldErrors = fieldErrors;

  @override
  final String? message;
  final Map<String, List<String>>? _fieldErrors;
  @override
  Map<String, List<String>>? get fieldErrors {
    final value = _fieldErrors;
    if (value == null) return null;
    if (_fieldErrors is EqualUnmodifiableMapView) return _fieldErrors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'XfApiException.validation(message: $message, fieldErrors: $fieldErrors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$XfApiValidationImpl &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality()
                .equals(other._fieldErrors, _fieldErrors));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, message, const DeepCollectionEquality().hash(_fieldErrors));

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$XfApiValidationImplCopyWith<_$XfApiValidationImpl> get copyWith =>
      __$$XfApiValidationImplCopyWithImpl<_$XfApiValidationImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) unauthorized,
    required TResult Function(String? message) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(String? message) conflict,
    required TResult Function(
            String? message, Map<String, List<String>>? fieldErrors)
        validation,
    required TResult Function(String? message) network,
    required TResult Function(int? statusCode, String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return validation(message, fieldErrors);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String? message)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(String? message)? conflict,
    TResult? Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult? Function(String? message)? network,
    TResult? Function(int? statusCode, String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return validation?.call(message, fieldErrors);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? unauthorized,
    TResult Function(String? message)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(String? message)? conflict,
    TResult Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult Function(String? message)? network,
    TResult Function(int? statusCode, String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (validation != null) {
      return validation(message, fieldErrors);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(XfApiUnauthorized value) unauthorized,
    required TResult Function(XfApiForbidden value) forbidden,
    required TResult Function(XfApiNotFound value) notFound,
    required TResult Function(XfApiConflict value) conflict,
    required TResult Function(XfApiValidation value) validation,
    required TResult Function(XfApiNetwork value) network,
    required TResult Function(XfApiServer value) server,
    required TResult Function(XfApiUnknown value) unknown,
  }) {
    return validation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(XfApiUnauthorized value)? unauthorized,
    TResult? Function(XfApiForbidden value)? forbidden,
    TResult? Function(XfApiNotFound value)? notFound,
    TResult? Function(XfApiConflict value)? conflict,
    TResult? Function(XfApiValidation value)? validation,
    TResult? Function(XfApiNetwork value)? network,
    TResult? Function(XfApiServer value)? server,
    TResult? Function(XfApiUnknown value)? unknown,
  }) {
    return validation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(XfApiUnauthorized value)? unauthorized,
    TResult Function(XfApiForbidden value)? forbidden,
    TResult Function(XfApiNotFound value)? notFound,
    TResult Function(XfApiConflict value)? conflict,
    TResult Function(XfApiValidation value)? validation,
    TResult Function(XfApiNetwork value)? network,
    TResult Function(XfApiServer value)? server,
    TResult Function(XfApiUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (validation != null) {
      return validation(this);
    }
    return orElse();
  }
}

abstract class XfApiValidation implements XfApiException {
  const factory XfApiValidation(
      {final String? message,
      final Map<String, List<String>>? fieldErrors}) = _$XfApiValidationImpl;

  @override
  String? get message;
  Map<String, List<String>>? get fieldErrors;

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$XfApiValidationImplCopyWith<_$XfApiValidationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$XfApiNetworkImplCopyWith<$Res>
    implements $XfApiExceptionCopyWith<$Res> {
  factory _$$XfApiNetworkImplCopyWith(
          _$XfApiNetworkImpl value, $Res Function(_$XfApiNetworkImpl) then) =
      __$$XfApiNetworkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$XfApiNetworkImplCopyWithImpl<$Res>
    extends _$XfApiExceptionCopyWithImpl<$Res, _$XfApiNetworkImpl>
    implements _$$XfApiNetworkImplCopyWith<$Res> {
  __$$XfApiNetworkImplCopyWithImpl(
      _$XfApiNetworkImpl _value, $Res Function(_$XfApiNetworkImpl) _then)
      : super(_value, _then);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$XfApiNetworkImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$XfApiNetworkImpl implements XfApiNetwork {
  const _$XfApiNetworkImpl({this.message});

  @override
  final String? message;

  @override
  String toString() {
    return 'XfApiException.network(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$XfApiNetworkImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$XfApiNetworkImplCopyWith<_$XfApiNetworkImpl> get copyWith =>
      __$$XfApiNetworkImplCopyWithImpl<_$XfApiNetworkImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) unauthorized,
    required TResult Function(String? message) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(String? message) conflict,
    required TResult Function(
            String? message, Map<String, List<String>>? fieldErrors)
        validation,
    required TResult Function(String? message) network,
    required TResult Function(int? statusCode, String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return network(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String? message)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(String? message)? conflict,
    TResult? Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult? Function(String? message)? network,
    TResult? Function(int? statusCode, String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return network?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? unauthorized,
    TResult Function(String? message)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(String? message)? conflict,
    TResult Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult Function(String? message)? network,
    TResult Function(int? statusCode, String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(XfApiUnauthorized value) unauthorized,
    required TResult Function(XfApiForbidden value) forbidden,
    required TResult Function(XfApiNotFound value) notFound,
    required TResult Function(XfApiConflict value) conflict,
    required TResult Function(XfApiValidation value) validation,
    required TResult Function(XfApiNetwork value) network,
    required TResult Function(XfApiServer value) server,
    required TResult Function(XfApiUnknown value) unknown,
  }) {
    return network(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(XfApiUnauthorized value)? unauthorized,
    TResult? Function(XfApiForbidden value)? forbidden,
    TResult? Function(XfApiNotFound value)? notFound,
    TResult? Function(XfApiConflict value)? conflict,
    TResult? Function(XfApiValidation value)? validation,
    TResult? Function(XfApiNetwork value)? network,
    TResult? Function(XfApiServer value)? server,
    TResult? Function(XfApiUnknown value)? unknown,
  }) {
    return network?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(XfApiUnauthorized value)? unauthorized,
    TResult Function(XfApiForbidden value)? forbidden,
    TResult Function(XfApiNotFound value)? notFound,
    TResult Function(XfApiConflict value)? conflict,
    TResult Function(XfApiValidation value)? validation,
    TResult Function(XfApiNetwork value)? network,
    TResult Function(XfApiServer value)? server,
    TResult Function(XfApiUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(this);
    }
    return orElse();
  }
}

abstract class XfApiNetwork implements XfApiException {
  const factory XfApiNetwork({final String? message}) = _$XfApiNetworkImpl;

  @override
  String? get message;

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$XfApiNetworkImplCopyWith<_$XfApiNetworkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$XfApiServerImplCopyWith<$Res>
    implements $XfApiExceptionCopyWith<$Res> {
  factory _$$XfApiServerImplCopyWith(
          _$XfApiServerImpl value, $Res Function(_$XfApiServerImpl) then) =
      __$$XfApiServerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? statusCode, String? message});
}

/// @nodoc
class __$$XfApiServerImplCopyWithImpl<$Res>
    extends _$XfApiExceptionCopyWithImpl<$Res, _$XfApiServerImpl>
    implements _$$XfApiServerImplCopyWith<$Res> {
  __$$XfApiServerImplCopyWithImpl(
      _$XfApiServerImpl _value, $Res Function(_$XfApiServerImpl) _then)
      : super(_value, _then);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusCode = freezed,
    Object? message = freezed,
  }) {
    return _then(_$XfApiServerImpl(
      statusCode: freezed == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$XfApiServerImpl implements XfApiServer {
  const _$XfApiServerImpl({this.statusCode, this.message});

  @override
  final int? statusCode;
  @override
  final String? message;

  @override
  String toString() {
    return 'XfApiException.server(statusCode: $statusCode, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$XfApiServerImpl &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, statusCode, message);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$XfApiServerImplCopyWith<_$XfApiServerImpl> get copyWith =>
      __$$XfApiServerImplCopyWithImpl<_$XfApiServerImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) unauthorized,
    required TResult Function(String? message) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(String? message) conflict,
    required TResult Function(
            String? message, Map<String, List<String>>? fieldErrors)
        validation,
    required TResult Function(String? message) network,
    required TResult Function(int? statusCode, String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return server(statusCode, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String? message)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(String? message)? conflict,
    TResult? Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult? Function(String? message)? network,
    TResult? Function(int? statusCode, String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return server?.call(statusCode, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? unauthorized,
    TResult Function(String? message)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(String? message)? conflict,
    TResult Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult Function(String? message)? network,
    TResult Function(int? statusCode, String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(statusCode, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(XfApiUnauthorized value) unauthorized,
    required TResult Function(XfApiForbidden value) forbidden,
    required TResult Function(XfApiNotFound value) notFound,
    required TResult Function(XfApiConflict value) conflict,
    required TResult Function(XfApiValidation value) validation,
    required TResult Function(XfApiNetwork value) network,
    required TResult Function(XfApiServer value) server,
    required TResult Function(XfApiUnknown value) unknown,
  }) {
    return server(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(XfApiUnauthorized value)? unauthorized,
    TResult? Function(XfApiForbidden value)? forbidden,
    TResult? Function(XfApiNotFound value)? notFound,
    TResult? Function(XfApiConflict value)? conflict,
    TResult? Function(XfApiValidation value)? validation,
    TResult? Function(XfApiNetwork value)? network,
    TResult? Function(XfApiServer value)? server,
    TResult? Function(XfApiUnknown value)? unknown,
  }) {
    return server?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(XfApiUnauthorized value)? unauthorized,
    TResult Function(XfApiForbidden value)? forbidden,
    TResult Function(XfApiNotFound value)? notFound,
    TResult Function(XfApiConflict value)? conflict,
    TResult Function(XfApiValidation value)? validation,
    TResult Function(XfApiNetwork value)? network,
    TResult Function(XfApiServer value)? server,
    TResult Function(XfApiUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(this);
    }
    return orElse();
  }
}

abstract class XfApiServer implements XfApiException {
  const factory XfApiServer({final int? statusCode, final String? message}) =
      _$XfApiServerImpl;

  int? get statusCode;
  @override
  String? get message;

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$XfApiServerImplCopyWith<_$XfApiServerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$XfApiUnknownImplCopyWith<$Res>
    implements $XfApiExceptionCopyWith<$Res> {
  factory _$$XfApiUnknownImplCopyWith(
          _$XfApiUnknownImpl value, $Res Function(_$XfApiUnknownImpl) then) =
      __$$XfApiUnknownImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$XfApiUnknownImplCopyWithImpl<$Res>
    extends _$XfApiExceptionCopyWithImpl<$Res, _$XfApiUnknownImpl>
    implements _$$XfApiUnknownImplCopyWith<$Res> {
  __$$XfApiUnknownImplCopyWithImpl(
      _$XfApiUnknownImpl _value, $Res Function(_$XfApiUnknownImpl) _then)
      : super(_value, _then);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$XfApiUnknownImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$XfApiUnknownImpl implements XfApiUnknown {
  const _$XfApiUnknownImpl({this.message});

  @override
  final String? message;

  @override
  String toString() {
    return 'XfApiException.unknown(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$XfApiUnknownImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$XfApiUnknownImplCopyWith<_$XfApiUnknownImpl> get copyWith =>
      __$$XfApiUnknownImplCopyWithImpl<_$XfApiUnknownImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? message) unauthorized,
    required TResult Function(String? message) forbidden,
    required TResult Function(String? message) notFound,
    required TResult Function(String? message) conflict,
    required TResult Function(
            String? message, Map<String, List<String>>? fieldErrors)
        validation,
    required TResult Function(String? message) network,
    required TResult Function(int? statusCode, String? message) server,
    required TResult Function(String? message) unknown,
  }) {
    return unknown(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? message)? unauthorized,
    TResult? Function(String? message)? forbidden,
    TResult? Function(String? message)? notFound,
    TResult? Function(String? message)? conflict,
    TResult? Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult? Function(String? message)? network,
    TResult? Function(int? statusCode, String? message)? server,
    TResult? Function(String? message)? unknown,
  }) {
    return unknown?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? message)? unauthorized,
    TResult Function(String? message)? forbidden,
    TResult Function(String? message)? notFound,
    TResult Function(String? message)? conflict,
    TResult Function(String? message, Map<String, List<String>>? fieldErrors)?
        validation,
    TResult Function(String? message)? network,
    TResult Function(int? statusCode, String? message)? server,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(XfApiUnauthorized value) unauthorized,
    required TResult Function(XfApiForbidden value) forbidden,
    required TResult Function(XfApiNotFound value) notFound,
    required TResult Function(XfApiConflict value) conflict,
    required TResult Function(XfApiValidation value) validation,
    required TResult Function(XfApiNetwork value) network,
    required TResult Function(XfApiServer value) server,
    required TResult Function(XfApiUnknown value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(XfApiUnauthorized value)? unauthorized,
    TResult? Function(XfApiForbidden value)? forbidden,
    TResult? Function(XfApiNotFound value)? notFound,
    TResult? Function(XfApiConflict value)? conflict,
    TResult? Function(XfApiValidation value)? validation,
    TResult? Function(XfApiNetwork value)? network,
    TResult? Function(XfApiServer value)? server,
    TResult? Function(XfApiUnknown value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(XfApiUnauthorized value)? unauthorized,
    TResult Function(XfApiForbidden value)? forbidden,
    TResult Function(XfApiNotFound value)? notFound,
    TResult Function(XfApiConflict value)? conflict,
    TResult Function(XfApiValidation value)? validation,
    TResult Function(XfApiNetwork value)? network,
    TResult Function(XfApiServer value)? server,
    TResult Function(XfApiUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class XfApiUnknown implements XfApiException {
  const factory XfApiUnknown({final String? message}) = _$XfApiUnknownImpl;

  @override
  String? get message;

  /// Create a copy of XfApiException
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$XfApiUnknownImplCopyWith<_$XfApiUnknownImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
