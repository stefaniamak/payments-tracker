import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:payments_tracker/data/models/serializers.dart';

part 'payment.g.dart';

abstract class Payment implements Built<Payment, PaymentBuilder> {
  String? get id;
  Timestamp? get payDate;
  int? get amount;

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
