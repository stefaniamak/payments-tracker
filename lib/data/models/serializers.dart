import 'package:built_collection/built_collection.dart';
import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:payments_tracker/data/models/app_user.dart';
import 'package:payments_tracker/data/models/client.dart';
import 'package:payments_tracker/data/models/contract.dart';
import 'package:payments_tracker/data/models/lesson.dart';
import 'package:payments_tracker/data/models/payment.dart';
import 'package:payments_tracker/data/plugins/timestamp_serializer_plugin.dart';

part 'serializers.g.dart';

@SerializersFor([
  AppUser,
  Client,
  Contract,
  Lesson,
  Payment,
])
final Serializers serializers = (_$serializers.toBuilder()
      ..addPlugin(StandardJsonPlugin())
      ..addPlugin(TimestampSerializerPlugin()))
    .build();
