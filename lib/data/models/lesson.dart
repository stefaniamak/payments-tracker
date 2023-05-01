import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:intl/intl.dart';
import 'package:payments_tracker/data/models/serializers.dart';
import 'package:payments_tracker/data/models/transaction.dart';

part 'lesson.g.dart';

abstract class Lesson implements AppTransaction, Built<Lesson, LessonBuilder> {
  String? get id;
  DateTime? get startingTime;
  DateTime? get endingTime;
  double? get lessonHours;
  double? get hourlyRate;
  String? get title;

  // todo: has error with converting timestamp to datetime
  @override
  DateTime getDate() => startingTime!.add(const Duration(hours: 3));

  @override
  String getFormattedDate() =>
      '${DateFormat.MMMMEEEEd('en').format(getDate())} ${DateFormat.Hm('en').format(getDate())}';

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
