import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:payments_tracker/data/models/serializers.dart';

part 'lesson.g.dart';

abstract class Lesson implements Built<Lesson, LessonBuilder> {
  String? get id;

  Lesson._();
  factory Lesson([void Function(LessonBuilder) updates]) = _$Lesson;

  Object? toJson() {
    return serializers.serializeWith(Lesson.serializer, this);
  }

  static Lesson? fromJson(Map<String, dynamic> json) {
    return serializers.deserializeWith(Lesson.serializer, json);
  }

  static Serializer<Lesson> get serializer => _$lessonSerializer;
}
