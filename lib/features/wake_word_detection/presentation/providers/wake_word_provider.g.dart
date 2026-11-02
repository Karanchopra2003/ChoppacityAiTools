// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wake_word_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(wakeWordLocalDataSource)
final wakeWordLocalDataSourceProvider = WakeWordLocalDataSourceProvider._();

final class WakeWordLocalDataSourceProvider
    extends
        $FunctionalProvider<
          WakeWordLocalDataSource,
          WakeWordLocalDataSource,
          WakeWordLocalDataSource
        >
    with $Provider<WakeWordLocalDataSource> {
  WakeWordLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wakeWordLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wakeWordLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<WakeWordLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WakeWordLocalDataSource create(Ref ref) {
    return wakeWordLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WakeWordLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WakeWordLocalDataSource>(value),
    );
  }
}

String _$wakeWordLocalDataSourceHash() =>
    r'72f659ddaa463f0e7b9ecc94b211ddee19fb7e12';

@ProviderFor(wakeWordRepository)
final wakeWordRepositoryProvider = WakeWordRepositoryProvider._();

final class WakeWordRepositoryProvider
    extends
        $FunctionalProvider<
          WakeWordRepository,
          WakeWordRepository,
          WakeWordRepository
        >
    with $Provider<WakeWordRepository> {
  WakeWordRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wakeWordRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wakeWordRepositoryHash();

  @$internal
  @override
  $ProviderElement<WakeWordRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WakeWordRepository create(Ref ref) {
    return wakeWordRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WakeWordRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WakeWordRepository>(value),
    );
  }
}

String _$wakeWordRepositoryHash() =>
    r'b6b80337f449f598ba2f1b4ba99ab43122e9e278';
