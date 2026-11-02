// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chatbot_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ChatbotViewModel)
final chatbotViewModelProvider = ChatbotViewModelProvider._();

final class ChatbotViewModelProvider
    extends $NotifierProvider<ChatbotViewModel, ChatbotState> {
  ChatbotViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatbotViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatbotViewModelHash();

  @$internal
  @override
  ChatbotViewModel create() => ChatbotViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatbotState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatbotState>(value),
    );
  }
}

String _$chatbotViewModelHash() => r'8be0d8da8f407328224a4efabf69a92b5d828399';

abstract class _$ChatbotViewModel extends $Notifier<ChatbotState> {
  ChatbotState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<ChatbotState, ChatbotState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ChatbotState, ChatbotState>,
              ChatbotState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
