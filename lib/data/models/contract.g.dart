// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contract.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<Contract> _$contractSerializer = new _$ContractSerializer();

class _$ContractSerializer implements StructuredSerializer<Contract> {
  @override
  final Iterable<Type> types = const [Contract, _$Contract];
  @override
  final String wireName = 'Contract';

  @override
  Iterable<Object?> serialize(Serializers serializers, Contract object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[];
    Object? value;
    value = object.id;
    if (value != null) {
      result
        ..add('id')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.appUserId;
    if (value != null) {
      result
        ..add('appUserId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.clientId;
    if (value != null) {
      result
        ..add('clientId')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.title;
    if (value != null) {
      result
        ..add('title')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.type;
    if (value != null) {
      result
        ..add('type')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(String)));
    }
    value = object.lessons;
    if (value != null) {
      result
        ..add('lessons')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(BuiltList, const [const FullType(Lesson)])));
    }
    value = object.payments;
    if (value != null) {
      result
        ..add('payments')
        ..add(serializers.serialize(value,
            specifiedType:
                const FullType(BuiltList, const [const FullType(Payment)])));
    }
    return result;
  }

  @override
  Contract deserialize(Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new ContractBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'id':
          result.id = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'appUserId':
          result.appUserId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'clientId':
          result.clientId = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'title':
          result.title = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'type':
          result.type = serializers.deserialize(value,
              specifiedType: const FullType(String)) as String?;
          break;
        case 'lessons':
          result.lessons.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(Lesson)]))!
              as BuiltList<Object?>);
          break;
        case 'payments':
          result.payments.replace(serializers.deserialize(value,
                  specifiedType: const FullType(
                      BuiltList, const [const FullType(Payment)]))!
              as BuiltList<Object?>);
          break;
      }
    }

    return result.build();
  }
}

class _$Contract extends Contract {
  @override
  final String? id;
  @override
  final String? appUserId;
  @override
  final String? clientId;
  @override
  final String? title;
  @override
  final String? type;
  @override
  final BuiltList<Lesson>? lessons;
  @override
  final BuiltList<Payment>? payments;

  factory _$Contract([void Function(ContractBuilder)? updates]) =>
      (new ContractBuilder()..update(updates))._build();

  _$Contract._(
      {this.id,
      this.appUserId,
      this.clientId,
      this.title,
      this.type,
      this.lessons,
      this.payments})
      : super._();

  @override
  Contract rebuild(void Function(ContractBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ContractBuilder toBuilder() => new ContractBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Contract &&
        id == other.id &&
        appUserId == other.appUserId &&
        clientId == other.clientId &&
        title == other.title &&
        type == other.type &&
        lessons == other.lessons &&
        payments == other.payments;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, appUserId.hashCode);
    _$hash = $jc(_$hash, clientId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, lessons.hashCode);
    _$hash = $jc(_$hash, payments.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Contract')
          ..add('id', id)
          ..add('appUserId', appUserId)
          ..add('clientId', clientId)
          ..add('title', title)
          ..add('type', type)
          ..add('lessons', lessons)
          ..add('payments', payments))
        .toString();
  }
}

class ContractBuilder implements Builder<Contract, ContractBuilder> {
  _$Contract? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _appUserId;
  String? get appUserId => _$this._appUserId;
  set appUserId(String? appUserId) => _$this._appUserId = appUserId;

  String? _clientId;
  String? get clientId => _$this._clientId;
  set clientId(String? clientId) => _$this._clientId = clientId;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  ListBuilder<Lesson>? _lessons;
  ListBuilder<Lesson> get lessons =>
      _$this._lessons ??= new ListBuilder<Lesson>();
  set lessons(ListBuilder<Lesson>? lessons) => _$this._lessons = lessons;

  ListBuilder<Payment>? _payments;
  ListBuilder<Payment> get payments =>
      _$this._payments ??= new ListBuilder<Payment>();
  set payments(ListBuilder<Payment>? payments) => _$this._payments = payments;

  ContractBuilder();

  ContractBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _appUserId = $v.appUserId;
      _clientId = $v.clientId;
      _title = $v.title;
      _type = $v.type;
      _lessons = $v.lessons?.toBuilder();
      _payments = $v.payments?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Contract other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$Contract;
  }

  @override
  void update(void Function(ContractBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Contract build() => _build();

  _$Contract _build() {
    _$Contract _$result;
    try {
      _$result = _$v ??
          new _$Contract._(
              id: id,
              appUserId: appUserId,
              clientId: clientId,
              title: title,
              type: type,
              lessons: _lessons?.build(),
              payments: _payments?.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'lessons';
        _lessons?.build();
        _$failedField = 'payments';
        _payments?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'Contract', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
