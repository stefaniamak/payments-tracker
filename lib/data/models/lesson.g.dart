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
      }
    }

    return result.build();
  }
}

class _$Lesson extends Lesson {
  @override
  final String? id;

  factory _$Lesson([void Function(LessonBuilder)? updates]) =>
      (new LessonBuilder()..update(updates))._build();

  _$Lesson._({this.id}) : super._();

  @override
  Lesson rebuild(void Function(LessonBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LessonBuilder toBuilder() => new LessonBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Lesson && id == other.id;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Lesson')..add('id', id)).toString();
  }
}

class LessonBuilder implements Builder<Lesson, LessonBuilder> {
  _$Lesson? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  LessonBuilder();

  LessonBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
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
    final _$result = _$v ?? new _$Lesson._(id: id);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
