// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ingredient_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IngredientPlan {

/// The lines that need work before cooking starts, in list order.
 List<PrepIngredient> get prep;/// The steps that use ingredients, in cooking order.
 List<StepIngredients> get steps;/// The lines no step uses, such as "salt to taste", in list order.
 List<IngredientLineId> get otherLineIds;
/// Create a copy of IngredientPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IngredientPlanCopyWith<IngredientPlan> get copyWith => _$IngredientPlanCopyWithImpl<IngredientPlan>(this as IngredientPlan, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IngredientPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IngredientPlan&&const DeepCollectionEquality().equals(other.prep, _this.prep)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&const DeepCollectionEquality().equals(other.otherLineIds, _this.otherLineIds));
}


@override
int get hashCode {
  final _this = this as IngredientPlan;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.prep),const DeepCollectionEquality().hash(_this.steps),const DeepCollectionEquality().hash(_this.otherLineIds));
}

@override
String toString() {
  final _this = this as IngredientPlan;
  return 'IngredientPlan(prep: ${_this.prep}, steps: ${_this.steps}, otherLineIds: ${_this.otherLineIds})';
}


}

/// @nodoc
abstract mixin class $IngredientPlanCopyWith<$Res>  {
  factory $IngredientPlanCopyWith(IngredientPlan value, $Res Function(IngredientPlan) _then) = _$IngredientPlanCopyWithImpl;
@useResult
$Res call({
 List<PrepIngredient> prep, List<StepIngredients> steps, List<IngredientLineId> otherLineIds
});




}
/// @nodoc
class _$IngredientPlanCopyWithImpl<$Res>
    implements $IngredientPlanCopyWith<$Res> {
  _$IngredientPlanCopyWithImpl(this._self, this._then);

  final IngredientPlan _self;
  final $Res Function(IngredientPlan) _then;

/// Create a copy of IngredientPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? prep = null,Object? steps = null,Object? otherLineIds = null,}) {
  return _then(IngredientPlan(
prep: null == prep ? _self.prep : prep // ignore: cast_nullable_to_non_nullable
as List<PrepIngredient>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<StepIngredients>,otherLineIds: null == otherLineIds ? _self.otherLineIds : otherLineIds // ignore: cast_nullable_to_non_nullable
as List<IngredientLineId>,
  ));
}

}


/// Adds pattern-matching-related methods to [IngredientPlan].
extension IngredientPlanPatterns on IngredientPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IngredientPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IngredientPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IngredientPlan value)  $default,){
final _that = this;
switch (_that) {
case _IngredientPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IngredientPlan value)?  $default,){
final _that = this;
switch (_that) {
case _IngredientPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PrepIngredient> prep,  List<StepIngredients> steps,  List<IngredientLineId> otherLineIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IngredientPlan() when $default != null:
return $default(_that.prep,_that.steps,_that.otherLineIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PrepIngredient> prep,  List<StepIngredients> steps,  List<IngredientLineId> otherLineIds)  $default,) {final _that = this;
switch (_that) {
case _IngredientPlan():
return $default(_that.prep,_that.steps,_that.otherLineIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PrepIngredient> prep,  List<StepIngredients> steps,  List<IngredientLineId> otherLineIds)?  $default,) {final _that = this;
switch (_that) {
case _IngredientPlan() when $default != null:
return $default(_that.prep,_that.steps,_that.otherLineIds);case _:
  return null;

}
}

}

/// @nodoc


class _IngredientPlan implements IngredientPlan {
  const _IngredientPlan({required  List<PrepIngredient> prep, required  List<StepIngredients> steps, required  List<IngredientLineId> otherLineIds}): _prep = prep,_steps = steps,_otherLineIds = otherLineIds;
  

/// The lines that need work before cooking starts, in list order.
 final  List<PrepIngredient> _prep;
/// The lines that need work before cooking starts, in list order.
@override List<PrepIngredient> get prep {
  if (_prep is EqualUnmodifiableListView) return _prep;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_prep);
}

/// The steps that use ingredients, in cooking order.
 final  List<StepIngredients> _steps;
/// The steps that use ingredients, in cooking order.
@override List<StepIngredients> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}

/// The lines no step uses, such as "salt to taste", in list order.
 final  List<IngredientLineId> _otherLineIds;
/// The lines no step uses, such as "salt to taste", in list order.
@override List<IngredientLineId> get otherLineIds {
  if (_otherLineIds is EqualUnmodifiableListView) return _otherLineIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_otherLineIds);
}


/// Create a copy of IngredientPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IngredientPlanCopyWith<_IngredientPlan> get copyWith => __$IngredientPlanCopyWithImpl<_IngredientPlan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IngredientPlan&&const DeepCollectionEquality().equals(other.prep, _prep)&&const DeepCollectionEquality().equals(other.steps, _steps)&&const DeepCollectionEquality().equals(other.otherLineIds, _otherLineIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_prep),const DeepCollectionEquality().hash(_steps),const DeepCollectionEquality().hash(_otherLineIds));
}

@override
String toString() {
    return 'IngredientPlan(prep: $prep, steps: $steps, otherLineIds: $otherLineIds)';
}


}

/// @nodoc
abstract mixin class _$IngredientPlanCopyWith<$Res> implements $IngredientPlanCopyWith<$Res> {
  factory _$IngredientPlanCopyWith(_IngredientPlan value, $Res Function(_IngredientPlan) _then) = __$IngredientPlanCopyWithImpl;
@override @useResult
$Res call({
 List<PrepIngredient> prep, List<StepIngredients> steps, List<IngredientLineId> otherLineIds
});




}
/// @nodoc
class __$IngredientPlanCopyWithImpl<$Res>
    implements _$IngredientPlanCopyWith<$Res> {
  __$IngredientPlanCopyWithImpl(this._self, this._then);

  final _IngredientPlan _self;
  final $Res Function(_IngredientPlan) _then;

/// Create a copy of IngredientPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prep = null,Object? steps = null,Object? otherLineIds = null,}) {
  return _then(_IngredientPlan(
prep: null == prep ? _self._prep : prep // ignore: cast_nullable_to_non_nullable
as List<PrepIngredient>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<StepIngredients>,otherLineIds: null == otherLineIds ? _self._otherLineIds : otherLineIds // ignore: cast_nullable_to_non_nullable
as List<IngredientLineId>,
  ));
}


}

/// @nodoc
mixin _$PrepIngredient {

 IngredientLineId get lineId; List<PrepAction> get actions;
/// Create a copy of PrepIngredient
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrepIngredientCopyWith<PrepIngredient> get copyWith => _$PrepIngredientCopyWithImpl<PrepIngredient>(this as PrepIngredient, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PrepIngredient;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrepIngredient&&(identical(other.lineId, _this.lineId) || other.lineId == _this.lineId)&&const DeepCollectionEquality().equals(other.actions, _this.actions));
}


@override
int get hashCode {
  final _this = this as PrepIngredient;
  return Object.hash(runtimeType,_this.lineId,const DeepCollectionEquality().hash(_this.actions));
}

@override
String toString() {
  final _this = this as PrepIngredient;
  return 'PrepIngredient(lineId: ${_this.lineId}, actions: ${_this.actions})';
}


}

/// @nodoc
abstract mixin class $PrepIngredientCopyWith<$Res>  {
  factory $PrepIngredientCopyWith(PrepIngredient value, $Res Function(PrepIngredient) _then) = _$PrepIngredientCopyWithImpl;
@useResult
$Res call({
 IngredientLineId lineId, List<PrepAction> actions
});




}
/// @nodoc
class _$PrepIngredientCopyWithImpl<$Res>
    implements $PrepIngredientCopyWith<$Res> {
  _$PrepIngredientCopyWithImpl(this._self, this._then);

  final PrepIngredient _self;
  final $Res Function(PrepIngredient) _then;

/// Create a copy of PrepIngredient
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lineId = null,Object? actions = null,}) {
  return _then(PrepIngredient(
lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as IngredientLineId,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as List<PrepAction>,
  ));
}

}


/// Adds pattern-matching-related methods to [PrepIngredient].
extension PrepIngredientPatterns on PrepIngredient {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrepIngredient value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrepIngredient() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrepIngredient value)  $default,){
final _that = this;
switch (_that) {
case _PrepIngredient():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrepIngredient value)?  $default,){
final _that = this;
switch (_that) {
case _PrepIngredient() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IngredientLineId lineId,  List<PrepAction> actions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrepIngredient() when $default != null:
return $default(_that.lineId,_that.actions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IngredientLineId lineId,  List<PrepAction> actions)  $default,) {final _that = this;
switch (_that) {
case _PrepIngredient():
return $default(_that.lineId,_that.actions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IngredientLineId lineId,  List<PrepAction> actions)?  $default,) {final _that = this;
switch (_that) {
case _PrepIngredient() when $default != null:
return $default(_that.lineId,_that.actions);case _:
  return null;

}
}

}

/// @nodoc


class _PrepIngredient implements PrepIngredient {
  const _PrepIngredient({required this.lineId, required  List<PrepAction> actions}): _actions = actions;
  

@override final  IngredientLineId lineId;
 final  List<PrepAction> _actions;
@override List<PrepAction> get actions {
  if (_actions is EqualUnmodifiableListView) return _actions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_actions);
}


/// Create a copy of PrepIngredient
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrepIngredientCopyWith<_PrepIngredient> get copyWith => __$PrepIngredientCopyWithImpl<_PrepIngredient>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrepIngredient&&(identical(other.lineId, lineId) || other.lineId == lineId)&&const DeepCollectionEquality().equals(other.actions, _actions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lineId,const DeepCollectionEquality().hash(_actions));
}

@override
String toString() {
    return 'PrepIngredient(lineId: $lineId, actions: $actions)';
}


}

/// @nodoc
abstract mixin class _$PrepIngredientCopyWith<$Res> implements $PrepIngredientCopyWith<$Res> {
  factory _$PrepIngredientCopyWith(_PrepIngredient value, $Res Function(_PrepIngredient) _then) = __$PrepIngredientCopyWithImpl;
@override @useResult
$Res call({
 IngredientLineId lineId, List<PrepAction> actions
});




}
/// @nodoc
class __$PrepIngredientCopyWithImpl<$Res>
    implements _$PrepIngredientCopyWith<$Res> {
  __$PrepIngredientCopyWithImpl(this._self, this._then);

  final _PrepIngredient _self;
  final $Res Function(_PrepIngredient) _then;

/// Create a copy of PrepIngredient
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lineId = null,Object? actions = null,}) {
  return _then(_PrepIngredient(
lineId: null == lineId ? _self.lineId : lineId // ignore: cast_nullable_to_non_nullable
as IngredientLineId,actions: null == actions ? _self._actions : actions // ignore: cast_nullable_to_non_nullable
as List<PrepAction>,
  ));
}


}

/// @nodoc
mixin _$StepIngredients {

 RecipeStepId get stepId;/// The step's number in the whole recipe, from 1.
 int get number; List<IngredientLineId> get lineIds;/// The spices this step adds, to measure into one bowl ahead: some of
/// [lineIds], next to each other there. Empty when the step adds fewer
/// than two.
 List<IngredientLineId> get spiceBowl;
/// Create a copy of StepIngredients
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StepIngredientsCopyWith<StepIngredients> get copyWith => _$StepIngredientsCopyWithImpl<StepIngredients>(this as StepIngredients, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StepIngredients;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StepIngredients&&(identical(other.stepId, _this.stepId) || other.stepId == _this.stepId)&&(identical(other.number, _this.number) || other.number == _this.number)&&const DeepCollectionEquality().equals(other.lineIds, _this.lineIds)&&const DeepCollectionEquality().equals(other.spiceBowl, _this.spiceBowl));
}


@override
int get hashCode {
  final _this = this as StepIngredients;
  return Object.hash(runtimeType,_this.stepId,_this.number,const DeepCollectionEquality().hash(_this.lineIds),const DeepCollectionEquality().hash(_this.spiceBowl));
}

@override
String toString() {
  final _this = this as StepIngredients;
  return 'StepIngredients(stepId: ${_this.stepId}, number: ${_this.number}, lineIds: ${_this.lineIds}, spiceBowl: ${_this.spiceBowl})';
}


}

/// @nodoc
abstract mixin class $StepIngredientsCopyWith<$Res>  {
  factory $StepIngredientsCopyWith(StepIngredients value, $Res Function(StepIngredients) _then) = _$StepIngredientsCopyWithImpl;
@useResult
$Res call({
 RecipeStepId stepId, int number, List<IngredientLineId> lineIds, List<IngredientLineId> spiceBowl
});




}
/// @nodoc
class _$StepIngredientsCopyWithImpl<$Res>
    implements $StepIngredientsCopyWith<$Res> {
  _$StepIngredientsCopyWithImpl(this._self, this._then);

  final StepIngredients _self;
  final $Res Function(StepIngredients) _then;

/// Create a copy of StepIngredients
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stepId = null,Object? number = null,Object? lineIds = null,Object? spiceBowl = null,}) {
  return _then(StepIngredients(
stepId: null == stepId ? _self.stepId : stepId // ignore: cast_nullable_to_non_nullable
as RecipeStepId,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,lineIds: null == lineIds ? _self.lineIds : lineIds // ignore: cast_nullable_to_non_nullable
as List<IngredientLineId>,spiceBowl: null == spiceBowl ? _self.spiceBowl : spiceBowl // ignore: cast_nullable_to_non_nullable
as List<IngredientLineId>,
  ));
}

}


/// Adds pattern-matching-related methods to [StepIngredients].
extension StepIngredientsPatterns on StepIngredients {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StepIngredients value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StepIngredients() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StepIngredients value)  $default,){
final _that = this;
switch (_that) {
case _StepIngredients():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StepIngredients value)?  $default,){
final _that = this;
switch (_that) {
case _StepIngredients() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RecipeStepId stepId,  int number,  List<IngredientLineId> lineIds,  List<IngredientLineId> spiceBowl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StepIngredients() when $default != null:
return $default(_that.stepId,_that.number,_that.lineIds,_that.spiceBowl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RecipeStepId stepId,  int number,  List<IngredientLineId> lineIds,  List<IngredientLineId> spiceBowl)  $default,) {final _that = this;
switch (_that) {
case _StepIngredients():
return $default(_that.stepId,_that.number,_that.lineIds,_that.spiceBowl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RecipeStepId stepId,  int number,  List<IngredientLineId> lineIds,  List<IngredientLineId> spiceBowl)?  $default,) {final _that = this;
switch (_that) {
case _StepIngredients() when $default != null:
return $default(_that.stepId,_that.number,_that.lineIds,_that.spiceBowl);case _:
  return null;

}
}

}

/// @nodoc


class _StepIngredients implements StepIngredients {
  const _StepIngredients({required this.stepId, required this.number, required  List<IngredientLineId> lineIds,  List<IngredientLineId> spiceBowl = const <IngredientLineId>[]}): _lineIds = lineIds,_spiceBowl = spiceBowl;
  

@override final  RecipeStepId stepId;
/// The step's number in the whole recipe, from 1.
@override final  int number;
 final  List<IngredientLineId> _lineIds;
@override List<IngredientLineId> get lineIds {
  if (_lineIds is EqualUnmodifiableListView) return _lineIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lineIds);
}

/// The spices this step adds, to measure into one bowl ahead: some of
/// [lineIds], next to each other there. Empty when the step adds fewer
/// than two.
 final  List<IngredientLineId> _spiceBowl;
/// The spices this step adds, to measure into one bowl ahead: some of
/// [lineIds], next to each other there. Empty when the step adds fewer
/// than two.
@override@JsonKey() List<IngredientLineId> get spiceBowl {
  if (_spiceBowl is EqualUnmodifiableListView) return _spiceBowl;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_spiceBowl);
}


/// Create a copy of StepIngredients
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StepIngredientsCopyWith<_StepIngredients> get copyWith => __$StepIngredientsCopyWithImpl<_StepIngredients>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StepIngredients&&(identical(other.stepId, stepId) || other.stepId == stepId)&&(identical(other.number, number) || other.number == number)&&const DeepCollectionEquality().equals(other.lineIds, _lineIds)&&const DeepCollectionEquality().equals(other.spiceBowl, _spiceBowl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stepId,number,const DeepCollectionEquality().hash(_lineIds),const DeepCollectionEquality().hash(_spiceBowl));
}

@override
String toString() {
    return 'StepIngredients(stepId: $stepId, number: $number, lineIds: $lineIds, spiceBowl: $spiceBowl)';
}


}

/// @nodoc
abstract mixin class _$StepIngredientsCopyWith<$Res> implements $StepIngredientsCopyWith<$Res> {
  factory _$StepIngredientsCopyWith(_StepIngredients value, $Res Function(_StepIngredients) _then) = __$StepIngredientsCopyWithImpl;
@override @useResult
$Res call({
 RecipeStepId stepId, int number, List<IngredientLineId> lineIds, List<IngredientLineId> spiceBowl
});




}
/// @nodoc
class __$StepIngredientsCopyWithImpl<$Res>
    implements _$StepIngredientsCopyWith<$Res> {
  __$StepIngredientsCopyWithImpl(this._self, this._then);

  final _StepIngredients _self;
  final $Res Function(_StepIngredients) _then;

/// Create a copy of StepIngredients
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stepId = null,Object? number = null,Object? lineIds = null,Object? spiceBowl = null,}) {
  return _then(_StepIngredients(
stepId: null == stepId ? _self.stepId : stepId // ignore: cast_nullable_to_non_nullable
as RecipeStepId,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,lineIds: null == lineIds ? _self._lineIds : lineIds // ignore: cast_nullable_to_non_nullable
as List<IngredientLineId>,spiceBowl: null == spiceBowl ? _self._spiceBowl : spiceBowl // ignore: cast_nullable_to_non_nullable
as List<IngredientLineId>,
  ));
}


}

// dart format on
