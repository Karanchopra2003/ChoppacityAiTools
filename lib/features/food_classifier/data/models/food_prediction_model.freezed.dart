// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_prediction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FoodPredictionModel {

 String get filename; List<FoodClassProbabilityModel> get predictions;
/// Create a copy of FoodPredictionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodPredictionModelCopyWith<FoodPredictionModel> get copyWith => _$FoodPredictionModelCopyWithImpl<FoodPredictionModel>(this as FoodPredictionModel, _$identity);

  /// Serializes this FoodPredictionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodPredictionModel&&(identical(other.filename, filename) || other.filename == filename)&&const DeepCollectionEquality().equals(other.predictions, predictions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,filename,const DeepCollectionEquality().hash(predictions));

@override
String toString() {
  return 'FoodPredictionModel(filename: $filename, predictions: $predictions)';
}


}

/// @nodoc
abstract mixin class $FoodPredictionModelCopyWith<$Res>  {
  factory $FoodPredictionModelCopyWith(FoodPredictionModel value, $Res Function(FoodPredictionModel) _then) = _$FoodPredictionModelCopyWithImpl;
@useResult
$Res call({
 String filename, List<FoodClassProbabilityModel> predictions
});




}
/// @nodoc
class _$FoodPredictionModelCopyWithImpl<$Res>
    implements $FoodPredictionModelCopyWith<$Res> {
  _$FoodPredictionModelCopyWithImpl(this._self, this._then);

  final FoodPredictionModel _self;
  final $Res Function(FoodPredictionModel) _then;

/// Create a copy of FoodPredictionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filename = null,Object? predictions = null,}) {
  return _then(_self.copyWith(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,predictions: null == predictions ? _self.predictions : predictions // ignore: cast_nullable_to_non_nullable
as List<FoodClassProbabilityModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodPredictionModel].
extension FoodPredictionModelPatterns on FoodPredictionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodPredictionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodPredictionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodPredictionModel value)  $default,){
final _that = this;
switch (_that) {
case _FoodPredictionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodPredictionModel value)?  $default,){
final _that = this;
switch (_that) {
case _FoodPredictionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String filename,  List<FoodClassProbabilityModel> predictions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodPredictionModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String filename,  List<FoodClassProbabilityModel> predictions)  $default,) {final _that = this;
switch (_that) {
case _FoodPredictionModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String filename,  List<FoodClassProbabilityModel> predictions)?  $default,) {final _that = this;
switch (_that) {
case _FoodPredictionModel() when $default != null:
return $default(_that.filename,_that.predictions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodPredictionModel extends FoodPredictionModel {
  const _FoodPredictionModel({required this.filename, required final  List<FoodClassProbabilityModel> predictions}): _predictions = predictions,super._();
  factory _FoodPredictionModel.fromJson(Map<String, dynamic> json) => _$FoodPredictionModelFromJson(json);

@override final  String filename;
 final  List<FoodClassProbabilityModel> _predictions;
@override List<FoodClassProbabilityModel> get predictions {
  if (_predictions is EqualUnmodifiableListView) return _predictions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_predictions);
}


/// Create a copy of FoodPredictionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodPredictionModelCopyWith<_FoodPredictionModel> get copyWith => __$FoodPredictionModelCopyWithImpl<_FoodPredictionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodPredictionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodPredictionModel&&(identical(other.filename, filename) || other.filename == filename)&&const DeepCollectionEquality().equals(other._predictions, _predictions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,filename,const DeepCollectionEquality().hash(_predictions));

@override
String toString() {
  return 'FoodPredictionModel(filename: $filename, predictions: $predictions)';
}


}

/// @nodoc
abstract mixin class _$FoodPredictionModelCopyWith<$Res> implements $FoodPredictionModelCopyWith<$Res> {
  factory _$FoodPredictionModelCopyWith(_FoodPredictionModel value, $Res Function(_FoodPredictionModel) _then) = __$FoodPredictionModelCopyWithImpl;
@override @useResult
$Res call({
 String filename, List<FoodClassProbabilityModel> predictions
});




}
/// @nodoc
class __$FoodPredictionModelCopyWithImpl<$Res>
    implements _$FoodPredictionModelCopyWith<$Res> {
  __$FoodPredictionModelCopyWithImpl(this._self, this._then);

  final _FoodPredictionModel _self;
  final $Res Function(_FoodPredictionModel) _then;

/// Create a copy of FoodPredictionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filename = null,Object? predictions = null,}) {
  return _then(_FoodPredictionModel(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,predictions: null == predictions ? _self._predictions : predictions // ignore: cast_nullable_to_non_nullable
as List<FoodClassProbabilityModel>,
  ));
}


}


/// @nodoc
mixin _$FoodClassProbabilityModel {

 String get food; double get confidence;
/// Create a copy of FoodClassProbabilityModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodClassProbabilityModelCopyWith<FoodClassProbabilityModel> get copyWith => _$FoodClassProbabilityModelCopyWithImpl<FoodClassProbabilityModel>(this as FoodClassProbabilityModel, _$identity);

  /// Serializes this FoodClassProbabilityModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodClassProbabilityModel&&(identical(other.food, food) || other.food == food)&&(identical(other.confidence, confidence) || other.confidence == confidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,food,confidence);

@override
String toString() {
  return 'FoodClassProbabilityModel(food: $food, confidence: $confidence)';
}


}

/// @nodoc
abstract mixin class $FoodClassProbabilityModelCopyWith<$Res>  {
  factory $FoodClassProbabilityModelCopyWith(FoodClassProbabilityModel value, $Res Function(FoodClassProbabilityModel) _then) = _$FoodClassProbabilityModelCopyWithImpl;
@useResult
$Res call({
 String food, double confidence
});




}
/// @nodoc
class _$FoodClassProbabilityModelCopyWithImpl<$Res>
    implements $FoodClassProbabilityModelCopyWith<$Res> {
  _$FoodClassProbabilityModelCopyWithImpl(this._self, this._then);

  final FoodClassProbabilityModel _self;
  final $Res Function(FoodClassProbabilityModel) _then;

/// Create a copy of FoodClassProbabilityModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? food = null,Object? confidence = null,}) {
  return _then(_self.copyWith(
food: null == food ? _self.food : food // ignore: cast_nullable_to_non_nullable
as String,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodClassProbabilityModel].
extension FoodClassProbabilityModelPatterns on FoodClassProbabilityModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodClassProbabilityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodClassProbabilityModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodClassProbabilityModel value)  $default,){
final _that = this;
switch (_that) {
case _FoodClassProbabilityModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodClassProbabilityModel value)?  $default,){
final _that = this;
switch (_that) {
case _FoodClassProbabilityModel() when $default != null:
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
case _FoodClassProbabilityModel() when $default != null:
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
case _FoodClassProbabilityModel():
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
case _FoodClassProbabilityModel() when $default != null:
return $default(_that.food,_that.confidence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodClassProbabilityModel extends FoodClassProbabilityModel {
  const _FoodClassProbabilityModel({required this.food, required this.confidence}): super._();
  factory _FoodClassProbabilityModel.fromJson(Map<String, dynamic> json) => _$FoodClassProbabilityModelFromJson(json);

@override final  String food;
@override final  double confidence;

/// Create a copy of FoodClassProbabilityModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodClassProbabilityModelCopyWith<_FoodClassProbabilityModel> get copyWith => __$FoodClassProbabilityModelCopyWithImpl<_FoodClassProbabilityModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodClassProbabilityModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodClassProbabilityModel&&(identical(other.food, food) || other.food == food)&&(identical(other.confidence, confidence) || other.confidence == confidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,food,confidence);

@override
String toString() {
  return 'FoodClassProbabilityModel(food: $food, confidence: $confidence)';
}


}

/// @nodoc
abstract mixin class _$FoodClassProbabilityModelCopyWith<$Res> implements $FoodClassProbabilityModelCopyWith<$Res> {
  factory _$FoodClassProbabilityModelCopyWith(_FoodClassProbabilityModel value, $Res Function(_FoodClassProbabilityModel) _then) = __$FoodClassProbabilityModelCopyWithImpl;
@override @useResult
$Res call({
 String food, double confidence
});




}
/// @nodoc
class __$FoodClassProbabilityModelCopyWithImpl<$Res>
    implements _$FoodClassProbabilityModelCopyWith<$Res> {
  __$FoodClassProbabilityModelCopyWithImpl(this._self, this._then);

  final _FoodClassProbabilityModel _self;
  final $Res Function(_FoodClassProbabilityModel) _then;

/// Create a copy of FoodClassProbabilityModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? food = null,Object? confidence = null,}) {
  return _then(_FoodClassProbabilityModel(
food: null == food ? _self.food : food // ignore: cast_nullable_to_non_nullable
as String,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
