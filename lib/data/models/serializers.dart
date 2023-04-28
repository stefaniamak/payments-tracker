import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';
import 'package:payments_tracker/data/models/app_user.dart';

part 'serializers.g.dart';

@SerializersFor([
  AppUser,
])
final Serializers serializers =
    (_$serializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
