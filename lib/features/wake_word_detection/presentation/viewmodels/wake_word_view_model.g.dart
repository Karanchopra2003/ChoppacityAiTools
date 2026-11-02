// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wake_word_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WakeWordViewModel)
final wakeWordViewModelProvider = WakeWordViewModelProvider._();

final class WakeWordViewModelProvider
    extends $NotifierProvider<WakeWordViewModel, WakeWordState> {
  WakeWordViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'wakeWordViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$wakeWordViewModelHash();

  @$internal
  @override
  WakeWordViewModel create() => WakeWordViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WakeWordState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WakeWordState>(value),
    );
  }
}

String _$wakeWordViewModelHash() => r'ba25f4b66e985aac7858e38ed776350b9ed119f4';

abstract class _$WakeWordViewModel extends $Notifier<WakeWordState> {
  WakeWordState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<WakeWordState, WakeWordState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WakeWordState, WakeWordState>,
              WakeWordState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
