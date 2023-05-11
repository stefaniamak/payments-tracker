import 'package:payments_tracker/data/models/lesson.dart';
import 'package:payments_tracker/data/models/payment.dart';

class PaymentsHelper {
  static double getRest(List<Lesson> lessons, List<Payment> payments) {
    double lessonCost = 0.0;
    double payedCost = 0.0;

    lessons.forEach((l) {
      lessonCost += l.hourlyRate! * l.lessonHours!;
    });

    payments.forEach((p) {
      payedCost += p.amount!;
    });

    return lessonCost - payedCost;
  }
}
