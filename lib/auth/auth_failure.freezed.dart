// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AuthFailure {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function(String? message) network,
    required TResult Function() refreshFailed,
    required TResult Function() biometricRequired,
    required TResult Function(String? message) unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function(String? message)? network,
    TResult? Function()? refreshFailed,
    TResult? Function()? biometricRequired,
    TResult? Function(String? message)? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function(String? message)? network,
    TResult Function()? refreshFailed,
    TResult Function()? biometricRequired,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentials value) invalidCredentials,
    required TResult Function(NetworkError value) network,
    required TResult Function(RefreshFailed value) refreshFailed,
    required TResult Function(BiometricRequired value) biometricRequired,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentials value)? invalidCredentials,
    TResult? Function(NetworkError value)? network,
    TResult? Function(RefreshFailed value)? refreshFailed,
    TResult? Function(BiometricRequired value)? biometricRequired,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentials value)? invalidCredentials,
    TResult Function(NetworkError value)? network,
    TResult Function(RefreshFailed value)? refreshFailed,
    TResult Function(BiometricRequired value)? biometricRequired,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthFailureCopyWith<$Res> {
  factory $AuthFailureCopyWith(
          AuthFailure value, $Res Function(AuthFailure) then) =
      _$AuthFailureCopyWithImpl<$Res, AuthFailure>;
}

/// @nodoc
class _$AuthFailureCopyWithImpl<$Res, $Val extends AuthFailure>
    implements $AuthFailureCopyWith<$Res> {
  _$AuthFailureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InvalidCredentialsImplCopyWith<$Res> {
  factory _$$InvalidCredentialsImplCopyWith(_$InvalidCredentialsImpl value,
          $Res Function(_$InvalidCredentialsImpl) then) =
      __$$InvalidCredentialsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InvalidCredentialsImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$InvalidCredentialsImpl>
    implements _$$InvalidCredentialsImplCopyWith<$Res> {
  __$$InvalidCredentialsImplCopyWithImpl(_$InvalidCredentialsImpl _value,
      $Res Function(_$InvalidCredentialsImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InvalidCredentialsImpl implements InvalidCredentials {
  const _$InvalidCredentialsImpl();

  @override
  String toString() {
    return 'AuthFailure.invalidCredentials()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$InvalidCredentialsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function(String? message) network,
    required TResult Function() refreshFailed,
    required TResult Function() biometricRequired,
    required TResult Function(String? message) unknown,
  }) {
    return invalidCredentials();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function(String? message)? network,
    TResult? Function()? refreshFailed,
    TResult? Function()? biometricRequired,
    TResult? Function(String? message)? unknown,
  }) {
    return invalidCredentials?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function(String? message)? network,
    TResult Function()? refreshFailed,
    TResult Function()? biometricRequired,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (invalidCredentials != null) {
      return invalidCredentials();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentials value) invalidCredentials,
    required TResult Function(NetworkError value) network,
    required TResult Function(RefreshFailed value) refreshFailed,
    required TResult Function(BiometricRequired value) biometricRequired,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return invalidCredentials(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentials value)? invalidCredentials,
    TResult? Function(NetworkError value)? network,
    TResult? Function(RefreshFailed value)? refreshFailed,
    TResult? Function(BiometricRequired value)? biometricRequired,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return invalidCredentials?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentials value)? invalidCredentials,
    TResult Function(NetworkError value)? network,
    TResult Function(RefreshFailed value)? refreshFailed,
    TResult Function(BiometricRequired value)? biometricRequired,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (invalidCredentials != null) {
      return invalidCredentials(this);
    }
    return orElse();
  }
}

abstract class InvalidCredentials implements AuthFailure {
  const factory InvalidCredentials() = _$InvalidCredentialsImpl;
}

/// @nodoc
abstract class _$$NetworkErrorImplCopyWith<$Res> {
  factory _$$NetworkErrorImplCopyWith(
          _$NetworkErrorImpl value, $Res Function(_$NetworkErrorImpl) then) =
      __$$NetworkErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$NetworkErrorImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$NetworkErrorImpl>
    implements _$$NetworkErrorImplCopyWith<$Res> {
  __$$NetworkErrorImplCopyWithImpl(
      _$NetworkErrorImpl _value, $Res Function(_$NetworkErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$NetworkErrorImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$NetworkErrorImpl implements NetworkError {
  const _$NetworkErrorImpl({this.message});

  @override
  final String? message;

  @override
  String toString() {
    return 'AuthFailure.network(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkErrorImplCopyWith<_$NetworkErrorImpl> get copyWith =>
      __$$NetworkErrorImplCopyWithImpl<_$NetworkErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function(String? message) network,
    required TResult Function() refreshFailed,
    required TResult Function() biometricRequired,
    required TResult Function(String? message) unknown,
  }) {
    return network(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function(String? message)? network,
    TResult? Function()? refreshFailed,
    TResult? Function()? biometricRequired,
    TResult? Function(String? message)? unknown,
  }) {
    return network?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function(String? message)? network,
    TResult Function()? refreshFailed,
    TResult Function()? biometricRequired,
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
    required TResult Function(InvalidCredentials value) invalidCredentials,
    required TResult Function(NetworkError value) network,
    required TResult Function(RefreshFailed value) refreshFailed,
    required TResult Function(BiometricRequired value) biometricRequired,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return network(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentials value)? invalidCredentials,
    TResult? Function(NetworkError value)? network,
    TResult? Function(RefreshFailed value)? refreshFailed,
    TResult? Function(BiometricRequired value)? biometricRequired,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return network?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentials value)? invalidCredentials,
    TResult Function(NetworkError value)? network,
    TResult Function(RefreshFailed value)? refreshFailed,
    TResult Function(BiometricRequired value)? biometricRequired,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(this);
    }
    return orElse();
  }
}

abstract class NetworkError implements AuthFailure {
  const factory NetworkError({final String? message}) = _$NetworkErrorImpl;

  String? get message;

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NetworkErrorImplCopyWith<_$NetworkErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$RefreshFailedImplCopyWith<$Res> {
  factory _$$RefreshFailedImplCopyWith(
          _$RefreshFailedImpl value, $Res Function(_$RefreshFailedImpl) then) =
      __$$RefreshFailedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshFailedImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$RefreshFailedImpl>
    implements _$$RefreshFailedImplCopyWith<$Res> {
  __$$RefreshFailedImplCopyWithImpl(
      _$RefreshFailedImpl _value, $Res Function(_$RefreshFailedImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RefreshFailedImpl implements RefreshFailed {
  const _$RefreshFailedImpl();

  @override
  String toString() {
    return 'AuthFailure.refreshFailed()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RefreshFailedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function(String? message) network,
    required TResult Function() refreshFailed,
    required TResult Function() biometricRequired,
    required TResult Function(String? message) unknown,
  }) {
    return refreshFailed();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function(String? message)? network,
    TResult? Function()? refreshFailed,
    TResult? Function()? biometricRequired,
    TResult? Function(String? message)? unknown,
  }) {
    return refreshFailed?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function(String? message)? network,
    TResult Function()? refreshFailed,
    TResult Function()? biometricRequired,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (refreshFailed != null) {
      return refreshFailed();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentials value) invalidCredentials,
    required TResult Function(NetworkError value) network,
    required TResult Function(RefreshFailed value) refreshFailed,
    required TResult Function(BiometricRequired value) biometricRequired,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return refreshFailed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentials value)? invalidCredentials,
    TResult? Function(NetworkError value)? network,
    TResult? Function(RefreshFailed value)? refreshFailed,
    TResult? Function(BiometricRequired value)? biometricRequired,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return refreshFailed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentials value)? invalidCredentials,
    TResult Function(NetworkError value)? network,
    TResult Function(RefreshFailed value)? refreshFailed,
    TResult Function(BiometricRequired value)? biometricRequired,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (refreshFailed != null) {
      return refreshFailed(this);
    }
    return orElse();
  }
}

abstract class RefreshFailed implements AuthFailure {
  const factory RefreshFailed() = _$RefreshFailedImpl;
}

/// @nodoc
abstract class _$$BiometricRequiredImplCopyWith<$Res> {
  factory _$$BiometricRequiredImplCopyWith(_$BiometricRequiredImpl value,
          $Res Function(_$BiometricRequiredImpl) then) =
      __$$BiometricRequiredImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$BiometricRequiredImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$BiometricRequiredImpl>
    implements _$$BiometricRequiredImplCopyWith<$Res> {
  __$$BiometricRequiredImplCopyWithImpl(_$BiometricRequiredImpl _value,
      $Res Function(_$BiometricRequiredImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$BiometricRequiredImpl implements BiometricRequired {
  const _$BiometricRequiredImpl();

  @override
  String toString() {
    return 'AuthFailure.biometricRequired()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$BiometricRequiredImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function(String? message) network,
    required TResult Function() refreshFailed,
    required TResult Function() biometricRequired,
    required TResult Function(String? message) unknown,
  }) {
    return biometricRequired();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function(String? message)? network,
    TResult? Function()? refreshFailed,
    TResult? Function()? biometricRequired,
    TResult? Function(String? message)? unknown,
  }) {
    return biometricRequired?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function(String? message)? network,
    TResult Function()? refreshFailed,
    TResult Function()? biometricRequired,
    TResult Function(String? message)? unknown,
    required TResult orElse(),
  }) {
    if (biometricRequired != null) {
      return biometricRequired();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvalidCredentials value) invalidCredentials,
    required TResult Function(NetworkError value) network,
    required TResult Function(RefreshFailed value) refreshFailed,
    required TResult Function(BiometricRequired value) biometricRequired,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return biometricRequired(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentials value)? invalidCredentials,
    TResult? Function(NetworkError value)? network,
    TResult? Function(RefreshFailed value)? refreshFailed,
    TResult? Function(BiometricRequired value)? biometricRequired,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return biometricRequired?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentials value)? invalidCredentials,
    TResult Function(NetworkError value)? network,
    TResult Function(RefreshFailed value)? refreshFailed,
    TResult Function(BiometricRequired value)? biometricRequired,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (biometricRequired != null) {
      return biometricRequired(this);
    }
    return orElse();
  }
}

abstract class BiometricRequired implements AuthFailure {
  const factory BiometricRequired() = _$BiometricRequiredImpl;
}

/// @nodoc
abstract class _$$UnknownAuthFailureImplCopyWith<$Res> {
  factory _$$UnknownAuthFailureImplCopyWith(_$UnknownAuthFailureImpl value,
          $Res Function(_$UnknownAuthFailureImpl) then) =
      __$$UnknownAuthFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$UnknownAuthFailureImplCopyWithImpl<$Res>
    extends _$AuthFailureCopyWithImpl<$Res, _$UnknownAuthFailureImpl>
    implements _$$UnknownAuthFailureImplCopyWith<$Res> {
  __$$UnknownAuthFailureImplCopyWithImpl(_$UnknownAuthFailureImpl _value,
      $Res Function(_$UnknownAuthFailureImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$UnknownAuthFailureImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$UnknownAuthFailureImpl implements UnknownAuthFailure {
  const _$UnknownAuthFailureImpl({this.message});

  @override
  final String? message;

  @override
  String toString() {
    return 'AuthFailure.unknown(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnknownAuthFailureImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnknownAuthFailureImplCopyWith<_$UnknownAuthFailureImpl> get copyWith =>
      __$$UnknownAuthFailureImplCopyWithImpl<_$UnknownAuthFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() invalidCredentials,
    required TResult Function(String? message) network,
    required TResult Function() refreshFailed,
    required TResult Function() biometricRequired,
    required TResult Function(String? message) unknown,
  }) {
    return unknown(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? invalidCredentials,
    TResult? Function(String? message)? network,
    TResult? Function()? refreshFailed,
    TResult? Function()? biometricRequired,
    TResult? Function(String? message)? unknown,
  }) {
    return unknown?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? invalidCredentials,
    TResult Function(String? message)? network,
    TResult Function()? refreshFailed,
    TResult Function()? biometricRequired,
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
    required TResult Function(InvalidCredentials value) invalidCredentials,
    required TResult Function(NetworkError value) network,
    required TResult Function(RefreshFailed value) refreshFailed,
    required TResult Function(BiometricRequired value) biometricRequired,
    required TResult Function(UnknownAuthFailure value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvalidCredentials value)? invalidCredentials,
    TResult? Function(NetworkError value)? network,
    TResult? Function(RefreshFailed value)? refreshFailed,
    TResult? Function(BiometricRequired value)? biometricRequired,
    TResult? Function(UnknownAuthFailure value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvalidCredentials value)? invalidCredentials,
    TResult Function(NetworkError value)? network,
    TResult Function(RefreshFailed value)? refreshFailed,
    TResult Function(BiometricRequired value)? biometricRequired,
    TResult Function(UnknownAuthFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class UnknownAuthFailure implements AuthFailure {
  const factory UnknownAuthFailure({final String? message}) =
      _$UnknownAuthFailureImpl;

  String? get message;

  /// Create a copy of AuthFailure
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnknownAuthFailureImplCopyWith<_$UnknownAuthFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
