import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:payments_tracker/data/hooks/picker_hooks.dart';
import 'package:payments_tracker/data/models/lesson.dart';

class DateTimeHelper {
  static DateTime getDateTimeFromStates(
      PickDateState pickDateState, PickTimeState pickTimeState) {
    return DateTime.now().copyWith(
      year: int.tryParse(pickDateState.yearState.value.toString()),
      month: pickDateState.monthState.items
              .indexOf(pickDateState.monthState.value.toString()) +
          1,
      day: int.tryParse(pickDateState.dayState.value.toString()),
      hour: int.tryParse(pickTimeState.hourState.value.toString()),
      minute: int.tryParse(pickTimeState.minuteState.value.toString()),
      millisecond: 0,
      microsecond: 0,
    );
  }

  static Timestamp getTimestampFromDateTime(DateTime dateTime) {
    return Timestamp.fromMillisecondsSinceEpoch(
        (dateTime.millisecondsSinceEpoch));
  }

  static String getFormattedDate(DateTime dateTime) =>
      '${DateFormat.MMMMEEEEd('en').format(dateTime)} ${DateFormat.Hm('en').format(dateTime)}';

  static String getFormattedTime(DateTime dateTime) {
    var newDateTime = dateTime.add(const Duration(hours: 3));
    return '${addZero(newDateTime.hour)}:${addZero(newDateTime.minute)}';
  }

  static String getFormattedDurationString(double numb) {
    return '${numb.toInt()}:${addZero(((numb - numb.toInt()).abs() * 60).toInt())}';
  }

  static Duration getFormattedDuration(double numb) {
    return Duration(
        hours: numb.toInt(),
        minutes: ((numb - numb.toInt()).abs() * 60).toInt());
  }

  static String getExtraDurationString(
      DateTime startDateTime, DateTime endDateTime, double lessonTime) {
    var difference = startDateTime
        .difference(endDateTime.subtract(getFormattedDuration(lessonTime)));
    if (difference.isNegative) {
      return ' + ${difference.abs().toString().split('.')[0]}';
    }
    return '';
  }

  static Duration getExtraDuration(Lesson l) {
    var difference = l.startingTime!.difference(
        l.endingTime!.subtract(getFormattedDuration(l.lessonHours!)));
    if (difference.isNegative) {
      return difference.abs();
    }
    return const Duration();
  }

  static double getExtraDurationInHours(Lesson l) {
    print(
        'DateTimeHelper.getExtraDuration(l).inMinutes: ${DateTimeHelper.getExtraDuration(l).inMinutes}');
    return (DateTimeHelper.getExtraDuration(l).inMinutes) / 60 * 10;
  }

  static String addZero(int num) => num <= 9 ? '0$num' : num.toString();
}
