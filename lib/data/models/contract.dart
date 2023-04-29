import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:payments_tracker/data/models/lesson.dart';
import 'package:payments_tracker/data/models/payment.dart';
import 'package:payments_tracker/data/models/serializers.dart';

part 'contract.g.dart';

abstract class Contract implements Built<Contract, ContractBuilder> {
  String? get id;
  String? get appUserId;
  String? get clientId;

  String? get title;
  String? get type;
  BuiltList<Lesson>? get lessons;
  BuiltList<Payment>? get payments;

  Contract._();
  factory Contract([void Function(ContractBuilder) updates]) = _$Contract;

  Object? toJson() {
    return serializers.serializeWith(Contract.serializer, this);
  }

  static Contract? fromJson(Map<String, dynamic> json) {
    return serializers.deserializeWith(Contract.serializer, json);
  }

  static Serializer<Contract> get serializer => _$contractSerializer;
}
