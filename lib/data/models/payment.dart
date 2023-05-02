import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:intl/intl.dart';
import 'package:payments_tracker/data/models/serializers.dart';
import 'package:payments_tracker/data/models/transaction.dart';

part 'payment.g.dart';

abstract class Payment
    implements AppTransaction, Built<Payment, PaymentBuilder> {
  String? get id;
  DateTime? get payDate;
  double? get amount;

  @override
  DateTime getDate() => payDate!.add(const Duration(hours: 3));

  @override
  String getFormattedDate() =>
      '${DateFormat.MMMMEEEEd('en').format(getDate())} ${DateFormat.Hm('en').format(getDate())}';

  Payment._();
  factory Payment([void Function(PaymentBuilder) updates]) = _$Payment;

  Object? toJson() {
    return serializers.serializeWith(Payment.serializer, this);
  }

  static Payment? fromJson(Map<String, dynamic> json) {
    return serializers.deserializeWith(Payment.serializer, json);
  }

  static Serializer<Payment> get serializer => _$paymentSerializer;
}
