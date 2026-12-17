// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisitEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VisitEvent()';
}


}

/// @nodoc
class $VisitEventCopyWith<$Res>  {
$VisitEventCopyWith(VisitEvent _, $Res Function(VisitEvent) __);
}


/// Adds pattern-matching-related methods to [VisitEvent].
extension VisitEventPatterns on VisitEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadVisits value)?  load,TResult Function( SaveVisit value)?  save,TResult Function( RetryVisitSync value)?  retrySync,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadVisits() when load != null:
return load(_that);case SaveVisit() when save != null:
return save(_that);case RetryVisitSync() when retrySync != null:
return retrySync(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadVisits value)  load,required TResult Function( SaveVisit value)  save,required TResult Function( RetryVisitSync value)  retrySync,}){
final _that = this;
switch (_that) {
case LoadVisits():
return load(_that);case SaveVisit():
return save(_that);case RetryVisitSync():
return retrySync(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadVisits value)?  load,TResult? Function( SaveVisit value)?  save,TResult? Function( RetryVisitSync value)?  retrySync,}){
final _that = this;
switch (_that) {
case LoadVisits() when load != null:
return load(_that);case SaveVisit() when save != null:
return save(_that);case RetryVisitSync() when retrySync != null:
return retrySync(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function( String shopName,  VisitOutcome outcome,  String note,  String? photoPath)?  save,TResult Function()?  retrySync,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadVisits() when load != null:
return load();case SaveVisit() when save != null:
return save(_that.shopName,_that.outcome,_that.note,_that.photoPath);case RetryVisitSync() when retrySync != null:
return retrySync();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function( String shopName,  VisitOutcome outcome,  String note,  String? photoPath)  save,required TResult Function()  retrySync,}) {final _that = this;
switch (_that) {
case LoadVisits():
return load();case SaveVisit():
return save(_that.shopName,_that.outcome,_that.note,_that.photoPath);case RetryVisitSync():
return retrySync();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function( String shopName,  VisitOutcome outcome,  String note,  String? photoPath)?  save,TResult? Function()?  retrySync,}) {final _that = this;
switch (_that) {
case LoadVisits() when load != null:
return load();case SaveVisit() when save != null:
return save(_that.shopName,_that.outcome,_that.note,_that.photoPath);case RetryVisitSync() when retrySync != null:
return retrySync();case _:
  return null;

}
}

}

/// @nodoc


class LoadVisits implements VisitEvent {
  const LoadVisits();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadVisits);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VisitEvent.load()';
}


}




/// @nodoc


class SaveVisit implements VisitEvent {
  const SaveVisit({required this.shopName, required this.outcome, required this.note, this.photoPath});
  

 final  String shopName;
 final  VisitOutcome outcome;
 final  String note;
 final  String? photoPath;

/// Create a copy of VisitEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveVisitCopyWith<SaveVisit> get copyWith => _$SaveVisitCopyWithImpl<SaveVisit>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveVisit&&(identical(other.shopName, shopName) || other.shopName == shopName)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.note, note) || other.note == note)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath));
}


@override
int get hashCode => Object.hash(runtimeType,shopName,outcome,note,photoPath);

@override
String toString() {
  return 'VisitEvent.save(shopName: $shopName, outcome: $outcome, note: $note, photoPath: $photoPath)';
}


}

/// @nodoc
abstract mixin class $SaveVisitCopyWith<$Res> implements $VisitEventCopyWith<$Res> {
  factory $SaveVisitCopyWith(SaveVisit value, $Res Function(SaveVisit) _then) = _$SaveVisitCopyWithImpl;
@useResult
$Res call({
 String shopName, VisitOutcome outcome, String note, String? photoPath
});




}
/// @nodoc
class _$SaveVisitCopyWithImpl<$Res>
    implements $SaveVisitCopyWith<$Res> {
  _$SaveVisitCopyWithImpl(this._self, this._then);

  final SaveVisit _self;
  final $Res Function(SaveVisit) _then;

/// Create a copy of VisitEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? shopName = null,Object? outcome = null,Object? note = null,Object? photoPath = freezed,}) {
  return _then(SaveVisit(
shopName: null == shopName ? _self.shopName : shopName // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as VisitOutcome,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class RetryVisitSync implements VisitEvent {
  const RetryVisitSync();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RetryVisitSync);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VisitEvent.retrySync()';
}


}




// dart format on
