import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:payments_tracker/data/models/serializers.dart';

part 'contract.g.dart';

abstract class Contract implements Built<Contract, ContractBuilder> {
  String? get title;
  String? get id;
  String? get type;

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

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
