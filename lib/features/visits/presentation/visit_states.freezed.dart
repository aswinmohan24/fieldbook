// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisitState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VisitState()';
}


}

/// @nodoc
class $VisitStateCopyWith<$Res>  {
$VisitStateCopyWith(VisitState _, $Res Function(VisitState) __);
}


/// Adds pattern-matching-related methods to [VisitState].
extension VisitStatePatterns on VisitState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VisitInitial value)?  initial,TResult Function( VisitLoading value)?  loading,TResult Function( VisitLoaded value)?  loaded,TResult Function( VisitFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VisitInitial() when initial != null:
return initial(_that);case VisitLoading() when loading != null:
return loading(_that);case VisitLoaded() when loaded != null:
return loaded(_that);case VisitFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VisitInitial value)  initial,required TResult Function( VisitLoading value)  loading,required TResult Function( VisitLoaded value)  loaded,required TResult Function( VisitFailure value)  failure,}){
final _that = this;
switch (_that) {
case VisitInitial():
return initial(_that);case VisitLoading():
return loading(_that);case VisitLoaded():
return loaded(_that);case VisitFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VisitInitial value)?  initial,TResult? Function( VisitLoading value)?  loading,TResult? Function( VisitLoaded value)?  loaded,TResult? Function( VisitFailure value)?  failure,}){
final _that = this;
switch (_that) {
case VisitInitial() when initial != null:
return initial(_that);case VisitLoading() when loading != null:
return loading(_that);case VisitLoaded() when loaded != null:
return loaded(_that);case VisitFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<Visit> visits)?  loaded,TResult Function( String message,  List<Visit>? visits)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VisitInitial() when initial != null:
return initial();case VisitLoading() when loading != null:
return loading();case VisitLoaded() when loaded != null:
return loaded(_that.visits);case VisitFailure() when failure != null:
return failure(_that.message,_that.visits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<Visit> visits)  loaded,required TResult Function( String message,  List<Visit>? visits)  failure,}) {final _that = this;
switch (_that) {
case VisitInitial():
return initial();case VisitLoading():
return loading();case VisitLoaded():
return loaded(_that.visits);case VisitFailure():
return failure(_that.message,_that.visits);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<Visit> visits)?  loaded,TResult? Function( String message,  List<Visit>? visits)?  failure,}) {final _that = this;
switch (_that) {
case VisitInitial() when initial != null:
return initial();case VisitLoading() when loading != null:
return loading();case VisitLoaded() when loaded != null:
return loaded(_that.visits);case VisitFailure() when failure != null:
return failure(_that.message,_that.visits);case _:
  return null;

}
}

}

/// @nodoc


class VisitInitial implements VisitState {
  const VisitInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VisitState.initial()';
}


}




/// @nodoc


class VisitLoading implements VisitState {
  const VisitLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VisitState.loading()';
}


}




/// @nodoc


class VisitLoaded implements VisitState {
  const VisitLoaded(final  List<Visit> visits): _visits = visits;
  

 final  List<Visit> _visits;
 List<Visit> get visits {
  if (_visits is EqualUnmodifiableListView) return _visits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_visits);
}


/// Create a copy of VisitState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitLoadedCopyWith<VisitLoaded> get copyWith => _$VisitLoadedCopyWithImpl<VisitLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitLoaded&&const DeepCollectionEquality().equals(other._visits, _visits));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_visits));

@override
String toString() {
  return 'VisitState.loaded(visits: $visits)';
}


}

/// @nodoc
abstract mixin class $VisitLoadedCopyWith<$Res> implements $VisitStateCopyWith<$Res> {
  factory $VisitLoadedCopyWith(VisitLoaded value, $Res Function(VisitLoaded) _then) = _$VisitLoadedCopyWithImpl;
@useResult
$Res call({
 List<Visit> visits
});




}
/// @nodoc
class _$VisitLoadedCopyWithImpl<$Res>
    implements $VisitLoadedCopyWith<$Res> {
  _$VisitLoadedCopyWithImpl(this._self, this._then);

  final VisitLoaded _self;
  final $Res Function(VisitLoaded) _then;

/// Create a copy of VisitState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? visits = null,}) {
  return _then(VisitLoaded(
null == visits ? _self._visits : visits // ignore: cast_nullable_to_non_nullable
as List<Visit>,
  ));
}


}

/// @nodoc


class VisitFailure implements VisitState {
  const VisitFailure(this.message, {final  List<Visit>? visits}): _visits = visits;
  

 final  String message;
 final  List<Visit>? _visits;
 List<Visit>? get visits {
  final value = _visits;
  if (value == null) return null;
  if (_visits is EqualUnmodifiableListView) return _visits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of VisitState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitFailureCopyWith<VisitFailure> get copyWith => _$VisitFailureCopyWithImpl<VisitFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitFailure&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._visits, _visits));
}


@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(_visits));

@override
String toString() {
  return 'VisitState.failure(message: $message, visits: $visits)';
}


}

/// @nodoc
abstract mixin class $VisitFailureCopyWith<$Res> implements $VisitStateCopyWith<$Res> {
  factory $VisitFailureCopyWith(VisitFailure value, $Res Function(VisitFailure) _then) = _$VisitFailureCopyWithImpl;
@useResult
$Res call({
 String message, List<Visit>? visits
});




}
/// @nodoc
class _$VisitFailureCopyWithImpl<$Res>
    implements $VisitFailureCopyWith<$Res> {
  _$VisitFailureCopyWithImpl(this._self, this._then);

  final VisitFailure _self;
  final $Res Function(VisitFailure) _then;

/// Create a copy of VisitState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? visits = freezed,}) {
  return _then(VisitFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,visits: freezed == visits ? _self._visits : visits // ignore: cast_nullable_to_non_nullable
as List<Visit>?,
  ));
}


}

// dart format on
