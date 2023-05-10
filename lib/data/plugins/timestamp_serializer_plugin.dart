import 'package:built_value/serializer.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Converts a Firestore [Timestamp] to a [DateTime] and vise versa.
///
/// Implementation note: It technically does not convert to a DateTime, since this is already handled by the existing plugin: 'package:built_value/src/date_time_serializer.dart'
/// which is loaded by default.
///
/// Credit: https://github.com/google/built_value.dart/issues/543#issuecomment-1416669688
class TimestampSerializerPlugin implements SerializerPlugin {
  @override
  Object? beforeSerialize(Object? object, FullType specifiedType) {
    if (object is DateTime && !object.isUtc && specifiedType.root == DateTime) {
      return object.toUtc();
    }

    return object;
  }

  @override
  Object? afterSerialize(Object? object, FullType specifiedType) {
    if (object is int && specifiedType.root == DateTime) {
      return Timestamp.fromMicrosecondsSinceEpoch(object);
    }

    return object;
  }

  @override
  Object? beforeDeserialize(Object? object, FullType specifiedType) {
    if (object is Timestamp && specifiedType.root == DateTime) {
      return object.microsecondsSinceEpoch;
    }

    return object;
  }

  @override
  Object? afterDeserialize(Object? object, FullType specifiedType) {
    return object;
  }
}
