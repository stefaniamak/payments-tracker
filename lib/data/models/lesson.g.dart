// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<Lesson> _$lessonSerializer = new _$LessonSerializer();

class _$LessonSerializer implements StructuredSerializer<Lesson> {
  @override
  final Iterable<Type> types = const [Lesson, _$Lesson];
  @override
  final String wireName = 'Lesson';

  @override
  Iterable<Object?> serialize(Serializers serializers, Lesson object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.id;
    if (value != null) {
      result
        ..add('id')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.startingTime;
    if (value != null) {
      result
        ..add('startingTime')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(Timestamp)));
    }
    value = object.endingTime;
    if (value != null) {
      result
        ..add('endingTime')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(Timestamp)));
    }
    value = object.lessonHours;
    if (value != null) {
      result
        ..add('lessonHours')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    value = object.hourlyRate;
    if (value != null) {
      result
        ..add('hourlyRate')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(double)));
    }
    return result;
  }

  @override
  Lesson deserialize(Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new LessonBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'startingTime':
          result.startingTime = serializers.deserialize(value,
              specifiedType: const FullType(Timestamp)) as Timestamp?;
          break;
        case 'endingTime':
          result.endingTime = serializers.deserialize(value,
              specifiedType: const FullType(Timestamp)) as Timestamp?;
          break;
        case 'lessonHours':
          result.lessonHours = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
        case 'hourlyRate':
          result.hourlyRate = serializers.deserialize(value,
              specifiedType: const FullType(double)) as double?;
          break;
      }
    }

    return result.build();
  }
}

class _$Lesson extends Lesson {
  @override
  final String? id;
  @override
  final Timestamp? startingTime;
  @override
  final Timestamp? endingTime;
  @override
  final double? lessonHours;
  @override
  final double? hourlyRate;

  factory _$Lesson([void Function(LessonBuilder)? updates]) =>
      (new LessonBuilder()..update(updates))._build();

  _$Lesson._(
      {this.id,
      this.startingTime,
      this.endingTime,
      this.lessonHours,
      this.hourlyRate})
      : super._();

  @override
  Lesson rebuild(void Function(LessonBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LessonBuilder toBuilder() => new LessonBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Lesson &&
        id == other.id &&
        startingTime == other.startingTime &&
        endingTime == other.endingTime &&
        lessonHours == other.lessonHours &&
        hourlyRate == other.hourlyRate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, startingTime.hashCode);
    _$hash = $jc(_$hash, endingTime.hashCode);
    _$hash = $jc(_$hash, lessonHours.hashCode);
    _$hash = $jc(_$hash, hourlyRate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Lesson')
          ..add('id', id)
          ..add('startingTime', startingTime)
          ..add('endingTime', endingTime)
          ..add('lessonHours', lessonHours)
          ..add('hourlyRate', hourlyRate))
        .toString();
  }
}

class LessonBuilder implements Builder<Lesson, LessonBuilder> {
  _$Lesson? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  Timestamp? _startingTime;
  Timestamp? get startingTime => _$this._startingTime;
  set startingTime(Timestamp? startingTime) =>
      _$this._startingTime = startingTime;

  Timestamp? _endingTime;
  Timestamp? get endingTime => _$this._endingTime;
  set endingTime(Timestamp? endingTime) => _$this._endingTime = endingTime;

  double? _lessonHours;
  double? get lessonHours => _$this._lessonHours;
  set lessonHours(double? lessonHours) => _$this._lessonHours = lessonHours;

  double? _hourlyRate;
  double? get hourlyRate => _$this._hourlyRate;
  set hourlyRate(double? hourlyRate) => _$this._hourlyRate = hourlyRate;

  LessonBuilder();

  LessonBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _startingTime = $v.startingTime;
      _endingTime = $v.endingTime;
      _lessonHours = $v.lessonHours;
      _hourlyRate = $v.hourlyRate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Lesson other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$Lesson;
  }

  @override
  void update(void Function(LessonBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Lesson build() => _build();

  _$Lesson _build() {
    final _$result = _$v ??
        new _$Lesson._(
            id: id,
            startingTime: startingTime,
            endingTime: endingTime,
            lessonHours: lessonHours,
            hourlyRate: hourlyRate);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
