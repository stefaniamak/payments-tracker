import 'package:payments_tracker/data/models/lesson.dart';
import 'package:payments_tracker/data/models/payment.dart';

import 'date_time_helper.dart';

class PaymentsHelper {
  static double getRest(List<Lesson> lessons, List<Payment> payments) {
    double lessonCost = 0.0;
    double payedCost = 0.0;

    for (var l in lessons) {
      lessonCost +=
          (l.lessonHours! + DateTimeHelper.getExtraDurationInHours(l)) *
              l.hourlyRate!;
    }

    for (var p in payments) {
      payedCost += p.amount!;
    }

    return lessonCost - payedCost;
  }
}
