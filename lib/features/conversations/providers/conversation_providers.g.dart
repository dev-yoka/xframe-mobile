// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$conversationRepositoryHash() =>
    r'ac9b25e187282d63dc4f6f765c54923910d6cb3c';

/// See also [conversationRepository].
@ProviderFor(conversationRepository)
final conversationRepositoryProvider =
    Provider<ConversationRepository>.internal(
  conversationRepository,
  name: r'conversationRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$conversationRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ConversationRepositoryRef = ProviderRef<ConversationRepository>;
String _$sseConsumerHash() => r'86453a21bf7bb789b8b25cdb3dff2269b6141e59';

/// See also [sseConsumer].
@ProviderFor(sseConsumer)
final sseConsumerProvider = Provider<SseConsumer>.internal(
  sseConsumer,
  name: r'sseConsumerProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$sseConsumerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SseConsumerRef = ProviderRef<SseConsumer>;
String _$conversationsListHash() => r'c444b8896a6325eb22695ea97727045fb28169c1';

/// See also [ConversationsList].
@ProviderFor(ConversationsList)
final conversationsListProvider = AutoDisposeAsyncNotifierProvider<
    ConversationsList, List<CachedConversation>>.internal(
  ConversationsList.new,
  name: r'conversationsListProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$conversationsListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ConversationsList
    = AutoDisposeAsyncNotifier<List<CachedConversation>>;
String _$conversationDetailHash() =>
    r'84d0065da68a3c76b75791ba3297de1e3f114a75';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$ConversationDetail
    extends BuildlessAutoDisposeAsyncNotifier<ConversationDetailState> {
  late final String conversationId;

  FutureOr<ConversationDetailState> build(
    String conversationId,
  );
}

/// See also [ConversationDetail].
@ProviderFor(ConversationDetail)
const conversationDetailProvider = ConversationDetailFamily();

/// See also [ConversationDetail].
class ConversationDetailFamily
    extends Family<AsyncValue<ConversationDetailState>> {
  /// See also [ConversationDetail].
  const ConversationDetailFamily();

  /// See also [ConversationDetail].
  ConversationDetailProvider call(
    String conversationId,
  ) {
    return ConversationDetailProvider(
      conversationId,
    );
  }

  @override
  ConversationDetailProvider getProviderOverride(
    covariant ConversationDetailProvider provider,
  ) {
    return call(
      provider.conversationId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'conversationDetailProvider';
}

/// See also [ConversationDetail].
class ConversationDetailProvider extends AutoDisposeAsyncNotifierProviderImpl<
    ConversationDetail, ConversationDetailState> {
  /// See also [ConversationDetail].
  ConversationDetailProvider(
    String conversationId,
  ) : this._internal(
          () => ConversationDetail()..conversationId = conversationId,
          from: conversationDetailProvider,
          name: r'conversationDetailProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$conversationDetailHash,
          dependencies: ConversationDetailFamily._dependencies,
          allTransitiveDependencies:
              ConversationDetailFamily._allTransitiveDependencies,
          conversationId: conversationId,
        );

  ConversationDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.conversationId,
  }) : super.internal();

  final String conversationId;

  @override
  FutureOr<ConversationDetailState> runNotifierBuild(
    covariant ConversationDetail notifier,
  ) {
    return notifier.build(
      conversationId,
    );
  }

  @override
  Override overrideWith(ConversationDetail Function() create) {
    return ProviderOverride(
      origin: this,
      override: ConversationDetailProvider._internal(
        () => create()..conversationId = conversationId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        conversationId: conversationId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<ConversationDetail,
      ConversationDetailState> createElement() {
    return _ConversationDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ConversationDetailProvider &&
        other.conversationId == conversationId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, conversationId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ConversationDetailRef
    on AutoDisposeAsyncNotifierProviderRef<ConversationDetailState> {
  /// The parameter `conversationId` of this provider.
  String get conversationId;
}

class _ConversationDetailProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<ConversationDetail,
        ConversationDetailState> with ConversationDetailRef {
  _ConversationDetailProviderElement(super.provider);

  @override
  String get conversationId =>
      (origin as ConversationDetailProvider).conversationId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
