// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chatbot_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(chatbotRemoteDataSource)
final chatbotRemoteDataSourceProvider = ChatbotRemoteDataSourceProvider._();

final class ChatbotRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          ChatbotRemoteDataSource,
          ChatbotRemoteDataSource,
          ChatbotRemoteDataSource
        >
    with $Provider<ChatbotRemoteDataSource> {
  ChatbotRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatbotRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatbotRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<ChatbotRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ChatbotRemoteDataSource create(Ref ref) {
    return chatbotRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatbotRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatbotRemoteDataSource>(value),
    );
  }
}

String _$chatbotRemoteDataSourceHash() =>
    r'c9c2401f8960fa0ba0771463fb773c3e5a6ea8b2';

@ProviderFor(chatbotRepository)
final chatbotRepositoryProvider = ChatbotRepositoryProvider._();

final class ChatbotRepositoryProvider
    extends
        $FunctionalProvider<
          ChatbotRepository,
          ChatbotRepository,
          ChatbotRepository
        >
    with $Provider<ChatbotRepository> {
  ChatbotRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatbotRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatbotRepositoryHash();

  @$internal
  @override
  $ProviderElement<ChatbotRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ChatbotRepository create(Ref ref) {
    return chatbotRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatbotRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatbotRepository>(value),
    );
  }
}

String _$chatbotRepositoryHash() => r'0beaccbc30d474b9fd9dc1da5b9dde2f957ccecc';

@ProviderFor(chatbotDatabase)
final chatbotDatabaseProvider = ChatbotDatabaseProvider._();

final class ChatbotDatabaseProvider
    extends
        $FunctionalProvider<ChatbotDatabase, ChatbotDatabase, ChatbotDatabase>
    with $Provider<ChatbotDatabase> {
  ChatbotDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatbotDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatbotDatabaseHash();

  @$internal
  @override
  $ProviderElement<ChatbotDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ChatbotDatabase create(Ref ref) {
    return chatbotDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatbotDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatbotDatabase>(value),
    );
  }
}

String _$chatbotDatabaseHash() => r'3c6b05898e7c91a1586653b78dc7534da785d5bf';

@ProviderFor(chatbotLocalDataSource)
final chatbotLocalDataSourceProvider = ChatbotLocalDataSourceProvider._();

final class ChatbotLocalDataSourceProvider
    extends
        $FunctionalProvider<
          ChatbotLocalDataSource,
          ChatbotLocalDataSource,
          ChatbotLocalDataSource
        >
    with $Provider<ChatbotLocalDataSource> {
  ChatbotLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatbotLocalDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatbotLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<ChatbotLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ChatbotLocalDataSource create(Ref ref) {
    return chatbotLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatbotLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatbotLocalDataSource>(value),
    );
  }
}

String _$chatbotLocalDataSourceHash() =>
    r'069b3896e17f09752622fbdfe923a86869794ef2';
