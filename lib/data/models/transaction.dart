import 'package:intl/intl.dart';

abstract class AppTransaction {
  DateTime getDate();
  String getFormattedDate() => DateFormat.MMMMEEEEd('en').format(getDate());
}

class CalendarParameters {
  static final _instance = CalendarParameters._internal();

  CalendarParameters._internal();

  factory CalendarParameters() => _instance;

  static final List<String> months = <String>[
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  static final List<int> days = Iterable<int>.generate(31).toList();
  static final List<int> years = [2020, 2021, 2022, 2023, 2024];

  static final List<int> hours = Iterable<int>.generate(24).toList();
  static final List<int> minutes = Iterable<int>.generate(60).toList();
}
