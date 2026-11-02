// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_prediction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FoodPrediction {

 String get filename; List<FoodClassProbability> get predictions;
/// Create a copy of FoodPrediction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodPredictionCopyWith<FoodPrediction> get copyWith => _$FoodPredictionCopyWithImpl<FoodPrediction>(this as FoodPrediction, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodPrediction&&(identical(other.filename, filename) || other.filename == filename)&&const DeepCollectionEquality().equals(other.predictions, predictions));
}


@override
int get hashCode => Object.hash(runtimeType,filename,const DeepCollectionEquality().hash(predictions));

@override
String toString() {
  return 'FoodPrediction(filename: $filename, predictions: $predictions)';
}


}

/// @nodoc
abstract mixin class $FoodPredictionCopyWith<$Res>  {
  factory $FoodPredictionCopyWith(FoodPrediction value, $Res Function(FoodPrediction) _then) = _$FoodPredictionCopyWithImpl;
@useResult
$Res call({
 String filename, List<FoodClassProbability> predictions
});




}
/// @nodoc
class _$FoodPredictionCopyWithImpl<$Res>
    implements $FoodPredictionCopyWith<$Res> {
  _$FoodPredictionCopyWithImpl(this._self, this._then);

  final FoodPrediction _self;
  final $Res Function(FoodPrediction) _then;

/// Create a copy of FoodPrediction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filename = null,Object? predictions = null,}) {
  return _then(_self.copyWith(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,predictions: null == predictions ? _self.predictions : predictions // ignore: cast_nullable_to_non_nullable
as List<FoodClassProbability>,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodPrediction].
extension FoodPredictionPatterns on FoodPrediction {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodPrediction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodPrediction() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodPrediction value)  $default,){
final _that = this;
switch (_that) {
case _FoodPrediction():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodPrediction value)?  $default,){
final _that = this;
switch (_that) {
case _FoodPrediction() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String filename,  List<FoodClassProbability> predictions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodPrediction() when $default != null:
return $default(_that.filename,_that.predictions);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String filename,  List<FoodClassProbability> predictions)  $default,) {final _that = this;
switch (_that) {
case _FoodPrediction():
return $default(_that.filename,_that.predictions);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String filename,  List<FoodClassProbability> predictions)?  $default,) {final _that = this;
switch (_that) {
case _FoodPrediction() when $default != null:
return $default(_that.filename,_that.predictions);case _:
  return null;

}
}

}

/// @nodoc


class _FoodPrediction implements FoodPrediction {
  const _FoodPrediction({required this.filename, required final  List<FoodClassProbability> predictions}): _predictions = predictions;
  

@override final  String filename;
 final  List<FoodClassProbability> _predictions;
@override List<FoodClassProbability> get predictions {
  if (_predictions is EqualUnmodifiableListView) return _predictions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_predictions);
}


/// Create a copy of FoodPrediction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodPredictionCopyWith<_FoodPrediction> get copyWith => __$FoodPredictionCopyWithImpl<_FoodPrediction>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodPrediction&&(identical(other.filename, filename) || other.filename == filename)&&const DeepCollectionEquality().equals(other._predictions, _predictions));
}


@override
int get hashCode => Object.hash(runtimeType,filename,const DeepCollectionEquality().hash(_predictions));

@override
String toString() {
  return 'FoodPrediction(filename: $filename, predictions: $predictions)';
}


}

/// @nodoc
abstract mixin class _$FoodPredictionCopyWith<$Res> implements $FoodPredictionCopyWith<$Res> {
  factory _$FoodPredictionCopyWith(_FoodPrediction value, $Res Function(_FoodPrediction) _then) = __$FoodPredictionCopyWithImpl;
@override @useResult
$Res call({
 String filename, List<FoodClassProbability> predictions
});




}
/// @nodoc
class __$FoodPredictionCopyWithImpl<$Res>
    implements _$FoodPredictionCopyWith<$Res> {
  __$FoodPredictionCopyWithImpl(this._self, this._then);

  final _FoodPrediction _self;
  final $Res Function(_FoodPrediction) _then;

/// Create a copy of FoodPrediction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filename = null,Object? predictions = null,}) {
  return _then(_FoodPrediction(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,predictions: null == predictions ? _self._predictions : predictions // ignore: cast_nullable_to_non_nullable
as List<FoodClassProbability>,
  ));
}


}

/// @nodoc
mixin _$FoodClassProbability {

 String get food; double get confidence;
/// Create a copy of FoodClassProbability
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodClassProbabilityCopyWith<FoodClassProbability> get copyWith => _$FoodClassProbabilityCopyWithImpl<FoodClassProbability>(this as FoodClassProbability, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodClassProbability&&(identical(other.food, food) || other.food == food)&&(identical(other.confidence, confidence) || other.confidence == confidence));
}


@override
int get hashCode => Object.hash(runtimeType,food,confidence);

@override
String toString() {
  return 'FoodClassProbability(food: $food, confidence: $confidence)';
}


}

/// @nodoc
abstract mixin class $FoodClassProbabilityCopyWith<$Res>  {
  factory $FoodClassProbabilityCopyWith(FoodClassProbability value, $Res Function(FoodClassProbability) _then) = _$FoodClassProbabilityCopyWithImpl;
@useResult
$Res call({
 String food, double confidence
});




}
/// @nodoc
class _$FoodClassProbabilityCopyWithImpl<$Res>
    implements $FoodClassProbabilityCopyWith<$Res> {
  _$FoodClassProbabilityCopyWithImpl(this._self, this._then);

  final FoodClassProbability _self;
  final $Res Function(FoodClassProbability) _then;

/// Create a copy of FoodClassProbability
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? food = null,Object? confidence = null,}) {
  return _then(_self.copyWith(
food: null == food ? _self.food : food // ignore: cast_nullable_to_non_nullable
as String,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodClassProbability].
extension FoodClassProbabilityPatterns on FoodClassProbability {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodClassProbability value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodClassProbability() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodClassProbability value)  $default,){
final _that = this;
switch (_that) {
case _FoodClassProbability():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodClassProbability value)?  $default,){
final _that = this;
switch (_that) {
case _FoodClassProbability() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String food,  double confidence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodClassProbability() when $default != null:
return $default(_that.food,_that.confidence);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String food,  double confidence)  $default,) {final _that = this;
switch (_that) {
case _FoodClassProbability():
return $default(_that.food,_that.confidence);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String food,  double confidence)?  $default,) {final _that = this;
switch (_that) {
case _FoodClassProbability() when $default != null:
return $default(_that.food,_that.confidence);case _:
  return null;

}
}

}

/// @nodoc


class _FoodClassProbability implements FoodClassProbability {
  const _FoodClassProbability({required this.food, required this.confidence});
  

@override final  String food;
@override final  double confidence;

/// Create a copy of FoodClassProbability
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodClassProbabilityCopyWith<_FoodClassProbability> get copyWith => __$FoodClassProbabilityCopyWithImpl<_FoodClassProbability>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodClassProbability&&(identical(other.food, food) || other.food == food)&&(identical(other.confidence, confidence) || other.confidence == confidence));
}


@override
int get hashCode => Object.hash(runtimeType,food,confidence);

@override
String toString() {
  return 'FoodClassProbability(food: $food, confidence: $confidence)';
}


}

/// @nodoc
abstract mixin class _$FoodClassProbabilityCopyWith<$Res> implements $FoodClassProbabilityCopyWith<$Res> {
  factory _$FoodClassProbabilityCopyWith(_FoodClassProbability value, $Res Function(_FoodClassProbability) _then) = __$FoodClassProbabilityCopyWithImpl;
@override @useResult
$Res call({
 String food, double confidence
});




}
/// @nodoc
class __$FoodClassProbabilityCopyWithImpl<$Res>
    implements _$FoodClassProbabilityCopyWith<$Res> {
  __$FoodClassProbabilityCopyWithImpl(this._self, this._then);

  final _FoodClassProbability _self;
  final $Res Function(_FoodClassProbability) _then;

/// Create a copy of FoodClassProbability
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? food = null,Object? confidence = null,}) {
  return _then(_FoodClassProbability(
food: null == food ? _self.food : food // ignore: cast_nullable_to_non_nullable
as String,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
