import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:payments_tracker/data/models/serializers.dart';

part 'app_user.g.dart';

abstract class AppUser implements Built<AppUser, AppUserBuilder> {
  String? get email;
  String? get name;
  String? get id;

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  AppUser._();
  factory AppUser([void Function(AppUserBuilder) updates]) = _$AppUser;

  Object? toJson() {
    return serializers.serializeWith(AppUser.serializer, this);
  }

  static AppUser? fromJson(Map<String, dynamic> json) {
    return serializers.deserializeWith(AppUser.serializer, json);
  }

  static Serializer<AppUser> get serializer => _$appUserSerializer;
}
