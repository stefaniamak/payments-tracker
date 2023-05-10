// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers = (new Serializers().toBuilder()
      ..add(AppUser.serializer)
      ..add(Client.serializer)
      ..add(Contract.serializer)
      ..add(Lesson.serializer)
      ..add(Payment.serializer)
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Contract)]),
          () => new ListBuilder<Contract>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Lesson)]),
          () => new ListBuilder<Lesson>())
      ..addBuilderFactory(
          const FullType(BuiltList, const [const FullType(Payment)]),
          () => new ListBuilder<Payment>()))
    .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
