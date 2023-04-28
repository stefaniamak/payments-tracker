import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/data/models/serializers.dart';

part 'client.g.dart';

abstract class Client implements Built<Client, ClientBuilder> {
  String? get name;
  String? get id;
  BuiltList<Contract> get contracts;

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  Client._();
  factory Client([void Function(ClientBuilder) updates]) = _$Client;

  Object? toJson() {
    return serializers.serializeWith(Client.serializer, this);
  }

  static Client? fromJson(Map<String, dynamic> json) {
    return serializers.deserializeWith(Client.serializer, json);
  }

  static Serializer<Client> get serializer => _$clientSerializer;
}
