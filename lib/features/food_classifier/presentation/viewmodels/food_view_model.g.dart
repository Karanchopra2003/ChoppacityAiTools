// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FoodPredictionNotifier)
final foodPredictionProvider = FoodPredictionNotifierProvider._();

final class FoodPredictionNotifierProvider
    extends
        $NotifierProvider<FoodPredictionNotifier, AsyncValue<FoodPrediction?>> {
  FoodPredictionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodPredictionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodPredictionNotifierHash();

  @$internal
  @override
  FoodPredictionNotifier create() => FoodPredictionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<FoodPrediction?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<FoodPrediction?>>(value),
    );
  }
}

String _$foodPredictionNotifierHash() =>
    r'f0abec3a523e2b36f1a68c1d9dcaa6bea66aa2a7';

abstract class _$FoodPredictionNotifier
    extends $Notifier<AsyncValue<FoodPrediction?>> {
  AsyncValue<FoodPrediction?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<FoodPrediction?>, AsyncValue<FoodPrediction?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<FoodPrediction?>,
                AsyncValue<FoodPrediction?>
              >,
              AsyncValue<FoodPrediction?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(foodClasses)
final foodClassesProvider = FoodClassesProvider._();

final class FoodClassesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<String>>,
          List<String>,
          FutureOr<List<String>>
        >
    with $FutureModifier<List<String>>, $FutureProvider<List<String>> {
  FoodClassesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodClassesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodClassesHash();

  @$internal
  @override
  $FutureProviderElement<List<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<String>> create(Ref ref) {
    return foodClasses(ref);
  }
}

String _$foodClassesHash() => r'83655139837dc89686e52f56dfffcb3b48aa9f56';
