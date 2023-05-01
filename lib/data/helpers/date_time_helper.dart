import 'package:payments_tracker/data/hooks/picker_hooks.dart';

class DateTimeHelper {
  static DateTime getDateTimeFromStates(
      PickDateState pickDateState, PickTimeState pickTimeState) {
    return DateTime.now().copyWith(
      year: pickDateState.yearState.value,
      month: pickDateState.monthState.items
          .indexOf(pickDateState.monthState.value),
      day: pickDateState.dayState.value,
      hour: pickTimeState.hourState.value,
      minute: pickTimeState.minuteState.value,
      millisecond: 0,
      microsecond: 0,
    );
  }
}
