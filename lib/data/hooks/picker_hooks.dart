import 'package:flutter_hooks/flutter_hooks.dart';

import '../models/transaction.dart';

class PickItemState {
  final dynamic value;
  final List<dynamic> items;
  final Function(dynamic) selectItem;

  PickItemState({
    required this.value,
    required this.items,
    required this.selectItem,
  });
}

PickItemState usePickItemState(List<dynamic> list, [initialItem]) {
  final selectedItem$ = useState(initialItem ?? list.first);

  final selectItem = useCallback((pickedItem) {
    print('updates item');
    selectedItem$.value = pickedItem;
  }, [selectedItem$.value]);

  return PickItemState(
    value: selectedItem$.value,
    items: list,
    selectItem: selectItem,
  );
}

class PickDateState {
  final PickItemState monthState;
  final PickItemState dayState;
  final PickItemState yearState;

  PickDateState({
    required this.monthState,
    required this.dayState,
    required this.yearState,
  });
}

PickDateState usePickDateState() {
  final monthState = usePickItemState(CalendarParameters.months,
      CalendarParameters.months[DateTime.now().month - 1]);

  // todo: adjust month days according to month
  final dayState =
      usePickItemState(CalendarParameters.days, DateTime.now().day);

  final yearState =
      usePickItemState(CalendarParameters.years, DateTime.now().year);

  return PickDateState(
    monthState: monthState,
    dayState: dayState,
    yearState: yearState,
  );
}

class PickTimeState {
  final PickItemState hourState;
  final PickItemState minuteState;

  PickTimeState({
    required this.hourState,
    required this.minuteState,
  });
}

PickTimeState usePickTimeState([int subtractHours = 0]) {
  final hourState = usePickItemState(CalendarParameters.hours,
      CalendarParameters.hours[DateTime.now().hour - subtractHours]);

  final minuteState =
      usePickItemState(CalendarParameters.minutes, DateTime.now().minute);

  return PickTimeState(
    hourState: hourState,
    minuteState: minuteState,
  );
}
