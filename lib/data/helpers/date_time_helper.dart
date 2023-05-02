import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:payments_tracker/data/hooks/picker_hooks.dart';

class DateTimeHelper {
  static DateTime getDateTimeFromStates(
      PickDateState pickDateState, PickTimeState pickTimeState) {
    return DateTime.now().copyWith(
      year: pickDateState.yearState.value,
      month: pickDateState.monthState.items
              .indexOf(pickDateState.monthState.value) +
          1,
      day: pickDateState.dayState.value,
      hour: pickTimeState.hourState.value,
      minute: pickTimeState.minuteState.value,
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
}
