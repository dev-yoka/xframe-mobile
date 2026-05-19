// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drift_database.dart';

// ignore_for_file: type=lint
class $PendingRunsTable extends PendingRuns
    with TableInfo<$PendingRunsTable, PendingRun> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingRunsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localUlidMeta =
      const VerificationMeta('localUlid');
  @override
  late final GeneratedColumn<String> localUlid = GeneratedColumn<String>(
      'local_ulid', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _conversationIdMeta =
      const VerificationMeta('conversationId');
  @override
  late final GeneratedColumn<String> conversationId = GeneratedColumn<String>(
      'conversation_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _messagesJsonMeta =
      const VerificationMeta('messagesJson');
  @override
  late final GeneratedColumn<String> messagesJson = GeneratedColumn<String>(
      'messages_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
      'state', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _attemptsMeta =
      const VerificationMeta('attempts');
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
      'attempts', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        localUlid,
        conversationId,
        messagesJson,
        state,
        attempts,
        lastError,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_runs';
  @override
  VerificationContext validateIntegrity(Insertable<PendingRun> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_ulid')) {
      context.handle(_localUlidMeta,
          localUlid.isAcceptableOrUnknown(data['local_ulid']!, _localUlidMeta));
    } else if (isInserting) {
      context.missing(_localUlidMeta);
    }
    if (data.containsKey('conversation_id')) {
      context.handle(
          _conversationIdMeta,
          conversationId.isAcceptableOrUnknown(
              data['conversation_id']!, _conversationIdMeta));
    } else if (isInserting) {
      context.missing(_conversationIdMeta);
    }
    if (data.containsKey('messages_json')) {
      context.handle(
          _messagesJsonMeta,
          messagesJson.isAcceptableOrUnknown(
              data['messages_json']!, _messagesJsonMeta));
    } else if (isInserting) {
      context.missing(_messagesJsonMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
          _stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    }
    if (data.containsKey('attempts')) {
      context.handle(_attemptsMeta,
          attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localUlid};
  @override
  PendingRun map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingRun(
      localUlid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_ulid'])!,
      conversationId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}conversation_id'])!,
      messagesJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}messages_json'])!,
      state: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state'])!,
      attempts: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}attempts'])!,
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $PendingRunsTable createAlias(String alias) {
    return $PendingRunsTable(attachedDatabase, alias);
  }
}

class PendingRun extends DataClass implements Insertable<PendingRun> {
  final String localUlid;
  final String conversationId;

  /// JSON array of message payloads for replay.
  final String messagesJson;
  final String state;
  final int attempts;
  final String? lastError;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PendingRun(
      {required this.localUlid,
      required this.conversationId,
      required this.messagesJson,
      required this.state,
      required this.attempts,
      this.lastError,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_ulid'] = Variable<String>(localUlid);
    map['conversation_id'] = Variable<String>(conversationId);
    map['messages_json'] = Variable<String>(messagesJson);
    map['state'] = Variable<String>(state);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PendingRunsCompanion toCompanion(bool nullToAbsent) {
    return PendingRunsCompanion(
      localUlid: Value(localUlid),
      conversationId: Value(conversationId),
      messagesJson: Value(messagesJson),
      state: Value(state),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PendingRun.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingRun(
      localUlid: serializer.fromJson<String>(json['localUlid']),
      conversationId: serializer.fromJson<String>(json['conversationId']),
      messagesJson: serializer.fromJson<String>(json['messagesJson']),
      state: serializer.fromJson<String>(json['state']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localUlid': serializer.toJson<String>(localUlid),
      'conversationId': serializer.toJson<String>(conversationId),
      'messagesJson': serializer.toJson<String>(messagesJson),
      'state': serializer.toJson<String>(state),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PendingRun copyWith(
          {String? localUlid,
          String? conversationId,
          String? messagesJson,
          String? state,
          int? attempts,
          Value<String?> lastError = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      PendingRun(
        localUlid: localUlid ?? this.localUlid,
        conversationId: conversationId ?? this.conversationId,
        messagesJson: messagesJson ?? this.messagesJson,
        state: state ?? this.state,
        attempts: attempts ?? this.attempts,
        lastError: lastError.present ? lastError.value : this.lastError,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  PendingRun copyWithCompanion(PendingRunsCompanion data) {
    return PendingRun(
      localUlid: data.localUlid.present ? data.localUlid.value : this.localUlid,
      conversationId: data.conversationId.present
          ? data.conversationId.value
          : this.conversationId,
      messagesJson: data.messagesJson.present
          ? data.messagesJson.value
          : this.messagesJson,
      state: data.state.present ? data.state.value : this.state,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingRun(')
          ..write('localUlid: $localUlid, ')
          ..write('conversationId: $conversationId, ')
          ..write('messagesJson: $messagesJson, ')
          ..write('state: $state, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(localUlid, conversationId, messagesJson,
      state, attempts, lastError, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingRun &&
          other.localUlid == this.localUlid &&
          other.conversationId == this.conversationId &&
          other.messagesJson == this.messagesJson &&
          other.state == this.state &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PendingRunsCompanion extends UpdateCompanion<PendingRun> {
  final Value<String> localUlid;
  final Value<String> conversationId;
  final Value<String> messagesJson;
  final Value<String> state;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PendingRunsCompanion({
    this.localUlid = const Value.absent(),
    this.conversationId = const Value.absent(),
    this.messagesJson = const Value.absent(),
    this.state = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingRunsCompanion.insert({
    required String localUlid,
    required String conversationId,
    required String messagesJson,
    this.state = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : localUlid = Value(localUlid),
        conversationId = Value(conversationId),
        messagesJson = Value(messagesJson),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<PendingRun> custom({
    Expression<String>? localUlid,
    Expression<String>? conversationId,
    Expression<String>? messagesJson,
    Expression<String>? state,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (localUlid != null) 'local_ulid': localUlid,
      if (conversationId != null) 'conversation_id': conversationId,
      if (messagesJson != null) 'messages_json': messagesJson,
      if (state != null) 'state': state,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingRunsCompanion copyWith(
      {Value<String>? localUlid,
      Value<String>? conversationId,
      Value<String>? messagesJson,
      Value<String>? state,
      Value<int>? attempts,
      Value<String?>? lastError,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return PendingRunsCompanion(
      localUlid: localUlid ?? this.localUlid,
      conversationId: conversationId ?? this.conversationId,
      messagesJson: messagesJson ?? this.messagesJson,
      state: state ?? this.state,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localUlid.present) {
      map['local_ulid'] = Variable<String>(localUlid.value);
    }
    if (conversationId.present) {
      map['conversation_id'] = Variable<String>(conversationId.value);
    }
    if (messagesJson.present) {
      map['messages_json'] = Variable<String>(messagesJson.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingRunsCompanion(')
          ..write('localUlid: $localUlid, ')
          ..write('conversationId: $conversationId, ')
          ..write('messagesJson: $messagesJson, ')
          ..write('state: $state, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingMessagesTable extends PendingMessages
    with TableInfo<$PendingMessagesTable, PendingMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localUlidMeta =
      const VerificationMeta('localUlid');
  @override
  late final GeneratedColumn<String> localUlid = GeneratedColumn<String>(
      'local_ulid', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _runLocalUlidMeta =
      const VerificationMeta('runLocalUlid');
  @override
  late final GeneratedColumn<String> runLocalUlid = GeneratedColumn<String>(
      'run_local_ulid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES pending_runs (local_ulid)'));
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sortOrderMeta =
      const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
      'sort_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [localUlid, runLocalUlid, payloadJson, sortOrder, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_messages';
  @override
  VerificationContext validateIntegrity(Insertable<PendingMessage> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_ulid')) {
      context.handle(_localUlidMeta,
          localUlid.isAcceptableOrUnknown(data['local_ulid']!, _localUlidMeta));
    } else if (isInserting) {
      context.missing(_localUlidMeta);
    }
    if (data.containsKey('run_local_ulid')) {
      context.handle(
          _runLocalUlidMeta,
          runLocalUlid.isAcceptableOrUnknown(
              data['run_local_ulid']!, _runLocalUlidMeta));
    } else if (isInserting) {
      context.missing(_runLocalUlidMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta,
          sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localUlid};
  @override
  PendingMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingMessage(
      localUlid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_ulid'])!,
      runLocalUlid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}run_local_ulid'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json'])!,
      sortOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $PendingMessagesTable createAlias(String alias) {
    return $PendingMessagesTable(attachedDatabase, alias);
  }
}

class PendingMessage extends DataClass implements Insertable<PendingMessage> {
  final String localUlid;
  final String runLocalUlid;

  /// JSON message body (role, content blocks, attachment refs).
  final String payloadJson;
  final int sortOrder;
  final DateTime createdAt;
  const PendingMessage(
      {required this.localUlid,
      required this.runLocalUlid,
      required this.payloadJson,
      required this.sortOrder,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_ulid'] = Variable<String>(localUlid);
    map['run_local_ulid'] = Variable<String>(runLocalUlid);
    map['payload_json'] = Variable<String>(payloadJson);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PendingMessagesCompanion toCompanion(bool nullToAbsent) {
    return PendingMessagesCompanion(
      localUlid: Value(localUlid),
      runLocalUlid: Value(runLocalUlid),
      payloadJson: Value(payloadJson),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory PendingMessage.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingMessage(
      localUlid: serializer.fromJson<String>(json['localUlid']),
      runLocalUlid: serializer.fromJson<String>(json['runLocalUlid']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localUlid': serializer.toJson<String>(localUlid),
      'runLocalUlid': serializer.toJson<String>(runLocalUlid),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PendingMessage copyWith(
          {String? localUlid,
          String? runLocalUlid,
          String? payloadJson,
          int? sortOrder,
          DateTime? createdAt}) =>
      PendingMessage(
        localUlid: localUlid ?? this.localUlid,
        runLocalUlid: runLocalUlid ?? this.runLocalUlid,
        payloadJson: payloadJson ?? this.payloadJson,
        sortOrder: sortOrder ?? this.sortOrder,
        createdAt: createdAt ?? this.createdAt,
      );
  PendingMessage copyWithCompanion(PendingMessagesCompanion data) {
    return PendingMessage(
      localUlid: data.localUlid.present ? data.localUlid.value : this.localUlid,
      runLocalUlid: data.runLocalUlid.present
          ? data.runLocalUlid.value
          : this.runLocalUlid,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingMessage(')
          ..write('localUlid: $localUlid, ')
          ..write('runLocalUlid: $runLocalUlid, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(localUlid, runLocalUlid, payloadJson, sortOrder, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingMessage &&
          other.localUlid == this.localUlid &&
          other.runLocalUlid == this.runLocalUlid &&
          other.payloadJson == this.payloadJson &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class PendingMessagesCompanion extends UpdateCompanion<PendingMessage> {
  final Value<String> localUlid;
  final Value<String> runLocalUlid;
  final Value<String> payloadJson;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PendingMessagesCompanion({
    this.localUlid = const Value.absent(),
    this.runLocalUlid = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingMessagesCompanion.insert({
    required String localUlid,
    required String runLocalUlid,
    required String payloadJson,
    this.sortOrder = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : localUlid = Value(localUlid),
        runLocalUlid = Value(runLocalUlid),
        payloadJson = Value(payloadJson),
        createdAt = Value(createdAt);
  static Insertable<PendingMessage> custom({
    Expression<String>? localUlid,
    Expression<String>? runLocalUlid,
    Expression<String>? payloadJson,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (localUlid != null) 'local_ulid': localUlid,
      if (runLocalUlid != null) 'run_local_ulid': runLocalUlid,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingMessagesCompanion copyWith(
      {Value<String>? localUlid,
      Value<String>? runLocalUlid,
      Value<String>? payloadJson,
      Value<int>? sortOrder,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return PendingMessagesCompanion(
      localUlid: localUlid ?? this.localUlid,
      runLocalUlid: runLocalUlid ?? this.runLocalUlid,
      payloadJson: payloadJson ?? this.payloadJson,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localUlid.present) {
      map['local_ulid'] = Variable<String>(localUlid.value);
    }
    if (runLocalUlid.present) {
      map['run_local_ulid'] = Variable<String>(runLocalUlid.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingMessagesCompanion(')
          ..write('localUlid: $localUlid, ')
          ..write('runLocalUlid: $runLocalUlid, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingAttachmentsTable extends PendingAttachments
    with TableInfo<$PendingAttachmentsTable, PendingAttachment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingAttachmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localUlidMeta =
      const VerificationMeta('localUlid');
  @override
  late final GeneratedColumn<String> localUlid = GeneratedColumn<String>(
      'local_ulid', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _runLocalUlidMeta =
      const VerificationMeta('runLocalUlid');
  @override
  late final GeneratedColumn<String> runLocalUlid = GeneratedColumn<String>(
      'run_local_ulid', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES pending_runs (local_ulid)'));
  static const VerificationMeta _localPathMeta =
      const VerificationMeta('localPath');
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
      'local_path', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _mimeTypeMeta =
      const VerificationMeta('mimeType');
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
      'mime_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
      'state', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _remoteIdMeta =
      const VerificationMeta('remoteId');
  @override
  late final GeneratedColumn<String> remoteId = GeneratedColumn<String>(
      'remote_id', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _lastErrorMeta =
      const VerificationMeta('lastError');
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
      'last_error', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        localUlid,
        runLocalUlid,
        localPath,
        mimeType,
        state,
        remoteId,
        lastError,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_attachments';
  @override
  VerificationContext validateIntegrity(Insertable<PendingAttachment> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_ulid')) {
      context.handle(_localUlidMeta,
          localUlid.isAcceptableOrUnknown(data['local_ulid']!, _localUlidMeta));
    } else if (isInserting) {
      context.missing(_localUlidMeta);
    }
    if (data.containsKey('run_local_ulid')) {
      context.handle(
          _runLocalUlidMeta,
          runLocalUlid.isAcceptableOrUnknown(
              data['run_local_ulid']!, _runLocalUlidMeta));
    } else if (isInserting) {
      context.missing(_runLocalUlidMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(_localPathMeta,
          localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta));
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(_mimeTypeMeta,
          mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta));
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
          _stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    }
    if (data.containsKey('remote_id')) {
      context.handle(_remoteIdMeta,
          remoteId.isAcceptableOrUnknown(data['remote_id']!, _remoteIdMeta));
    }
    if (data.containsKey('last_error')) {
      context.handle(_lastErrorMeta,
          lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localUlid};
  @override
  PendingAttachment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingAttachment(
      localUlid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_ulid'])!,
      runLocalUlid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}run_local_ulid'])!,
      localPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}local_path'])!,
      mimeType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mime_type'])!,
      state: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state'])!,
      remoteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remote_id']),
      lastError: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}last_error']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $PendingAttachmentsTable createAlias(String alias) {
    return $PendingAttachmentsTable(attachedDatabase, alias);
  }
}

class PendingAttachment extends DataClass
    implements Insertable<PendingAttachment> {
  final String localUlid;
  final String runLocalUlid;
  final String localPath;
  final String mimeType;
  final String state;
  final String? remoteId;
  final String? lastError;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PendingAttachment(
      {required this.localUlid,
      required this.runLocalUlid,
      required this.localPath,
      required this.mimeType,
      required this.state,
      this.remoteId,
      this.lastError,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_ulid'] = Variable<String>(localUlid);
    map['run_local_ulid'] = Variable<String>(runLocalUlid);
    map['local_path'] = Variable<String>(localPath);
    map['mime_type'] = Variable<String>(mimeType);
    map['state'] = Variable<String>(state);
    if (!nullToAbsent || remoteId != null) {
      map['remote_id'] = Variable<String>(remoteId);
    }
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PendingAttachmentsCompanion toCompanion(bool nullToAbsent) {
    return PendingAttachmentsCompanion(
      localUlid: Value(localUlid),
      runLocalUlid: Value(runLocalUlid),
      localPath: Value(localPath),
      mimeType: Value(mimeType),
      state: Value(state),
      remoteId: remoteId == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteId),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PendingAttachment.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingAttachment(
      localUlid: serializer.fromJson<String>(json['localUlid']),
      runLocalUlid: serializer.fromJson<String>(json['runLocalUlid']),
      localPath: serializer.fromJson<String>(json['localPath']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      state: serializer.fromJson<String>(json['state']),
      remoteId: serializer.fromJson<String?>(json['remoteId']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localUlid': serializer.toJson<String>(localUlid),
      'runLocalUlid': serializer.toJson<String>(runLocalUlid),
      'localPath': serializer.toJson<String>(localPath),
      'mimeType': serializer.toJson<String>(mimeType),
      'state': serializer.toJson<String>(state),
      'remoteId': serializer.toJson<String?>(remoteId),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PendingAttachment copyWith(
          {String? localUlid,
          String? runLocalUlid,
          String? localPath,
          String? mimeType,
          String? state,
          Value<String?> remoteId = const Value.absent(),
          Value<String?> lastError = const Value.absent(),
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      PendingAttachment(
        localUlid: localUlid ?? this.localUlid,
        runLocalUlid: runLocalUlid ?? this.runLocalUlid,
        localPath: localPath ?? this.localPath,
        mimeType: mimeType ?? this.mimeType,
        state: state ?? this.state,
        remoteId: remoteId.present ? remoteId.value : this.remoteId,
        lastError: lastError.present ? lastError.value : this.lastError,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  PendingAttachment copyWithCompanion(PendingAttachmentsCompanion data) {
    return PendingAttachment(
      localUlid: data.localUlid.present ? data.localUlid.value : this.localUlid,
      runLocalUlid: data.runLocalUlid.present
          ? data.runLocalUlid.value
          : this.runLocalUlid,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      state: data.state.present ? data.state.value : this.state,
      remoteId: data.remoteId.present ? data.remoteId.value : this.remoteId,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingAttachment(')
          ..write('localUlid: $localUlid, ')
          ..write('runLocalUlid: $runLocalUlid, ')
          ..write('localPath: $localPath, ')
          ..write('mimeType: $mimeType, ')
          ..write('state: $state, ')
          ..write('remoteId: $remoteId, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(localUlid, runLocalUlid, localPath, mimeType,
      state, remoteId, lastError, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingAttachment &&
          other.localUlid == this.localUlid &&
          other.runLocalUlid == this.runLocalUlid &&
          other.localPath == this.localPath &&
          other.mimeType == this.mimeType &&
          other.state == this.state &&
          other.remoteId == this.remoteId &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PendingAttachmentsCompanion extends UpdateCompanion<PendingAttachment> {
  final Value<String> localUlid;
  final Value<String> runLocalUlid;
  final Value<String> localPath;
  final Value<String> mimeType;
  final Value<String> state;
  final Value<String?> remoteId;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PendingAttachmentsCompanion({
    this.localUlid = const Value.absent(),
    this.runLocalUlid = const Value.absent(),
    this.localPath = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.state = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingAttachmentsCompanion.insert({
    required String localUlid,
    required String runLocalUlid,
    required String localPath,
    required String mimeType,
    this.state = const Value.absent(),
    this.remoteId = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : localUlid = Value(localUlid),
        runLocalUlid = Value(runLocalUlid),
        localPath = Value(localPath),
        mimeType = Value(mimeType),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<PendingAttachment> custom({
    Expression<String>? localUlid,
    Expression<String>? runLocalUlid,
    Expression<String>? localPath,
    Expression<String>? mimeType,
    Expression<String>? state,
    Expression<String>? remoteId,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (localUlid != null) 'local_ulid': localUlid,
      if (runLocalUlid != null) 'run_local_ulid': runLocalUlid,
      if (localPath != null) 'local_path': localPath,
      if (mimeType != null) 'mime_type': mimeType,
      if (state != null) 'state': state,
      if (remoteId != null) 'remote_id': remoteId,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingAttachmentsCompanion copyWith(
      {Value<String>? localUlid,
      Value<String>? runLocalUlid,
      Value<String>? localPath,
      Value<String>? mimeType,
      Value<String>? state,
      Value<String?>? remoteId,
      Value<String?>? lastError,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return PendingAttachmentsCompanion(
      localUlid: localUlid ?? this.localUlid,
      runLocalUlid: runLocalUlid ?? this.runLocalUlid,
      localPath: localPath ?? this.localPath,
      mimeType: mimeType ?? this.mimeType,
      state: state ?? this.state,
      remoteId: remoteId ?? this.remoteId,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localUlid.present) {
      map['local_ulid'] = Variable<String>(localUlid.value);
    }
    if (runLocalUlid.present) {
      map['run_local_ulid'] = Variable<String>(runLocalUlid.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (remoteId.present) {
      map['remote_id'] = Variable<String>(remoteId.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingAttachmentsCompanion(')
          ..write('localUlid: $localUlid, ')
          ..write('runLocalUlid: $runLocalUlid, ')
          ..write('localPath: $localPath, ')
          ..write('mimeType: $mimeType, ')
          ..write('state: $state, ')
          ..write('remoteId: $remoteId, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedConversationsTable extends CachedConversations
    with TableInfo<$CachedConversationsTable, CachedConversation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedConversationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isPinnedMeta =
      const VerificationMeta('isPinned');
  @override
  late final GeneratedColumn<bool> isPinned = GeneratedColumn<bool>(
      'is_pinned', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_pinned" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isArchivedMeta =
      const VerificationMeta('isArchived');
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
      'is_archived', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_archived" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _payloadJsonMeta =
      const VerificationMeta('payloadJson');
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
      'payload_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, title, isPinned, isArchived, updatedAt, payloadJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_conversations';
  @override
  VerificationContext validateIntegrity(Insertable<CachedConversation> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    }
    if (data.containsKey('is_pinned')) {
      context.handle(_isPinnedMeta,
          isPinned.isAcceptableOrUnknown(data['is_pinned']!, _isPinnedMeta));
    }
    if (data.containsKey('is_archived')) {
      context.handle(
          _isArchivedMeta,
          isArchived.isAcceptableOrUnknown(
              data['is_archived']!, _isArchivedMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
          _payloadJsonMeta,
          payloadJson.isAcceptableOrUnknown(
              data['payload_json']!, _payloadJsonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedConversation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedConversation(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title']),
      isPinned: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_pinned'])!,
      isArchived: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_archived'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      payloadJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}payload_json']),
    );
  }

  @override
  $CachedConversationsTable createAlias(String alias) {
    return $CachedConversationsTable(attachedDatabase, alias);
  }
}

class CachedConversation extends DataClass
    implements Insertable<CachedConversation> {
  final String id;
  final String? title;
  final bool isPinned;
  final bool isArchived;
  final DateTime updatedAt;

  /// Full server payload for Phase 4 merge logic.
  final String? payloadJson;
  const CachedConversation(
      {required this.id,
      this.title,
      required this.isPinned,
      required this.isArchived,
      required this.updatedAt,
      this.payloadJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    map['is_pinned'] = Variable<bool>(isPinned);
    map['is_archived'] = Variable<bool>(isArchived);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || payloadJson != null) {
      map['payload_json'] = Variable<String>(payloadJson);
    }
    return map;
  }

  CachedConversationsCompanion toCompanion(bool nullToAbsent) {
    return CachedConversationsCompanion(
      id: Value(id),
      title:
          title == null && nullToAbsent ? const Value.absent() : Value(title),
      isPinned: Value(isPinned),
      isArchived: Value(isArchived),
      updatedAt: Value(updatedAt),
      payloadJson: payloadJson == null && nullToAbsent
          ? const Value.absent()
          : Value(payloadJson),
    );
  }

  factory CachedConversation.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedConversation(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String?>(json['title']),
      isPinned: serializer.fromJson<bool>(json['isPinned']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      payloadJson: serializer.fromJson<String?>(json['payloadJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String?>(title),
      'isPinned': serializer.toJson<bool>(isPinned),
      'isArchived': serializer.toJson<bool>(isArchived),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'payloadJson': serializer.toJson<String?>(payloadJson),
    };
  }

  CachedConversation copyWith(
          {String? id,
          Value<String?> title = const Value.absent(),
          bool? isPinned,
          bool? isArchived,
          DateTime? updatedAt,
          Value<String?> payloadJson = const Value.absent()}) =>
      CachedConversation(
        id: id ?? this.id,
        title: title.present ? title.value : this.title,
        isPinned: isPinned ?? this.isPinned,
        isArchived: isArchived ?? this.isArchived,
        updatedAt: updatedAt ?? this.updatedAt,
        payloadJson: payloadJson.present ? payloadJson.value : this.payloadJson,
      );
  CachedConversation copyWithCompanion(CachedConversationsCompanion data) {
    return CachedConversation(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      isPinned: data.isPinned.present ? data.isPinned.value : this.isPinned,
      isArchived:
          data.isArchived.present ? data.isArchived.value : this.isArchived,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      payloadJson:
          data.payloadJson.present ? data.payloadJson.value : this.payloadJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedConversation(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('isPinned: $isPinned, ')
          ..write('isArchived: $isArchived, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('payloadJson: $payloadJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, isPinned, isArchived, updatedAt, payloadJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedConversation &&
          other.id == this.id &&
          other.title == this.title &&
          other.isPinned == this.isPinned &&
          other.isArchived == this.isArchived &&
          other.updatedAt == this.updatedAt &&
          other.payloadJson == this.payloadJson);
}

class CachedConversationsCompanion extends UpdateCompanion<CachedConversation> {
  final Value<String> id;
  final Value<String?> title;
  final Value<bool> isPinned;
  final Value<bool> isArchived;
  final Value<DateTime> updatedAt;
  final Value<String?> payloadJson;
  final Value<int> rowid;
  const CachedConversationsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.isPinned = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedConversationsCompanion.insert({
    required String id,
    this.title = const Value.absent(),
    this.isPinned = const Value.absent(),
    this.isArchived = const Value.absent(),
    required DateTime updatedAt,
    this.payloadJson = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        updatedAt = Value(updatedAt);
  static Insertable<CachedConversation> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<bool>? isPinned,
    Expression<bool>? isArchived,
    Expression<DateTime>? updatedAt,
    Expression<String>? payloadJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (isPinned != null) 'is_pinned': isPinned,
      if (isArchived != null) 'is_archived': isArchived,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedConversationsCompanion copyWith(
      {Value<String>? id,
      Value<String?>? title,
      Value<bool>? isPinned,
      Value<bool>? isArchived,
      Value<DateTime>? updatedAt,
      Value<String?>? payloadJson,
      Value<int>? rowid}) {
    return CachedConversationsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      isPinned: isPinned ?? this.isPinned,
      isArchived: isArchived ?? this.isArchived,
      updatedAt: updatedAt ?? this.updatedAt,
      payloadJson: payloadJson ?? this.payloadJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (isPinned.present) {
      map['is_pinned'] = Variable<bool>(isPinned.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedConversationsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('isPinned: $isPinned, ')
          ..write('isArchived: $isArchived, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CachedMessagesTable extends CachedMessages
    with TableInfo<$CachedMessagesTable, CachedMessage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _conversationIdMeta =
      const VerificationMeta('conversationId');
  @override
  late final GeneratedColumn<String> conversationId = GeneratedColumn<String>(
      'conversation_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES cached_conversations (id)'));
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
      'seq', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
      'role', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _contentJsonMeta =
      const VerificationMeta('contentJson');
  @override
  late final GeneratedColumn<String> contentJson = GeneratedColumn<String>(
      'content_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, conversationId, seq, role, contentJson, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_messages';
  @override
  VerificationContext validateIntegrity(Insertable<CachedMessage> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('conversation_id')) {
      context.handle(
          _conversationIdMeta,
          conversationId.isAcceptableOrUnknown(
              data['conversation_id']!, _conversationIdMeta));
    } else if (isInserting) {
      context.missing(_conversationIdMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
          _seqMeta, seq.isAcceptableOrUnknown(data['seq']!, _seqMeta));
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
          _roleMeta, role.isAcceptableOrUnknown(data['role']!, _roleMeta));
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('content_json')) {
      context.handle(
          _contentJsonMeta,
          contentJson.isAcceptableOrUnknown(
              data['content_json']!, _contentJsonMeta));
    } else if (isInserting) {
      context.missing(_contentJsonMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedMessage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedMessage(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      conversationId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}conversation_id'])!,
      seq: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}seq'])!,
      role: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}role'])!,
      contentJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}content_json'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $CachedMessagesTable createAlias(String alias) {
    return $CachedMessagesTable(attachedDatabase, alias);
  }
}

class CachedMessage extends DataClass implements Insertable<CachedMessage> {
  final String id;
  final String conversationId;
  final int seq;
  final String role;
  final String contentJson;
  final DateTime createdAt;
  const CachedMessage(
      {required this.id,
      required this.conversationId,
      required this.seq,
      required this.role,
      required this.contentJson,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['conversation_id'] = Variable<String>(conversationId);
    map['seq'] = Variable<int>(seq);
    map['role'] = Variable<String>(role);
    map['content_json'] = Variable<String>(contentJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CachedMessagesCompanion toCompanion(bool nullToAbsent) {
    return CachedMessagesCompanion(
      id: Value(id),
      conversationId: Value(conversationId),
      seq: Value(seq),
      role: Value(role),
      contentJson: Value(contentJson),
      createdAt: Value(createdAt),
    );
  }

  factory CachedMessage.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedMessage(
      id: serializer.fromJson<String>(json['id']),
      conversationId: serializer.fromJson<String>(json['conversationId']),
      seq: serializer.fromJson<int>(json['seq']),
      role: serializer.fromJson<String>(json['role']),
      contentJson: serializer.fromJson<String>(json['contentJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'conversationId': serializer.toJson<String>(conversationId),
      'seq': serializer.toJson<int>(seq),
      'role': serializer.toJson<String>(role),
      'contentJson': serializer.toJson<String>(contentJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CachedMessage copyWith(
          {String? id,
          String? conversationId,
          int? seq,
          String? role,
          String? contentJson,
          DateTime? createdAt}) =>
      CachedMessage(
        id: id ?? this.id,
        conversationId: conversationId ?? this.conversationId,
        seq: seq ?? this.seq,
        role: role ?? this.role,
        contentJson: contentJson ?? this.contentJson,
        createdAt: createdAt ?? this.createdAt,
      );
  CachedMessage copyWithCompanion(CachedMessagesCompanion data) {
    return CachedMessage(
      id: data.id.present ? data.id.value : this.id,
      conversationId: data.conversationId.present
          ? data.conversationId.value
          : this.conversationId,
      seq: data.seq.present ? data.seq.value : this.seq,
      role: data.role.present ? data.role.value : this.role,
      contentJson:
          data.contentJson.present ? data.contentJson.value : this.contentJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedMessage(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('seq: $seq, ')
          ..write('role: $role, ')
          ..write('contentJson: $contentJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, conversationId, seq, role, contentJson, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedMessage &&
          other.id == this.id &&
          other.conversationId == this.conversationId &&
          other.seq == this.seq &&
          other.role == this.role &&
          other.contentJson == this.contentJson &&
          other.createdAt == this.createdAt);
}

class CachedMessagesCompanion extends UpdateCompanion<CachedMessage> {
  final Value<String> id;
  final Value<String> conversationId;
  final Value<int> seq;
  final Value<String> role;
  final Value<String> contentJson;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const CachedMessagesCompanion({
    this.id = const Value.absent(),
    this.conversationId = const Value.absent(),
    this.seq = const Value.absent(),
    this.role = const Value.absent(),
    this.contentJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedMessagesCompanion.insert({
    required String id,
    required String conversationId,
    required int seq,
    required String role,
    required String contentJson,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        conversationId = Value(conversationId),
        seq = Value(seq),
        role = Value(role),
        contentJson = Value(contentJson),
        createdAt = Value(createdAt);
  static Insertable<CachedMessage> custom({
    Expression<String>? id,
    Expression<String>? conversationId,
    Expression<int>? seq,
    Expression<String>? role,
    Expression<String>? contentJson,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (conversationId != null) 'conversation_id': conversationId,
      if (seq != null) 'seq': seq,
      if (role != null) 'role': role,
      if (contentJson != null) 'content_json': contentJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedMessagesCompanion copyWith(
      {Value<String>? id,
      Value<String>? conversationId,
      Value<int>? seq,
      Value<String>? role,
      Value<String>? contentJson,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return CachedMessagesCompanion(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      seq: seq ?? this.seq,
      role: role ?? this.role,
      contentJson: contentJson ?? this.contentJson,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (conversationId.present) {
      map['conversation_id'] = Variable<String>(conversationId.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (contentJson.present) {
      map['content_json'] = Variable<String>(contentJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedMessagesCompanion(')
          ..write('id: $id, ')
          ..write('conversationId: $conversationId, ')
          ..write('seq: $seq, ')
          ..write('role: $role, ')
          ..write('contentJson: $contentJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$XframeDatabase extends GeneratedDatabase {
  _$XframeDatabase(QueryExecutor e) : super(e);
  $XframeDatabaseManager get managers => $XframeDatabaseManager(this);
  late final $PendingRunsTable pendingRuns = $PendingRunsTable(this);
  late final $PendingMessagesTable pendingMessages =
      $PendingMessagesTable(this);
  late final $PendingAttachmentsTable pendingAttachments =
      $PendingAttachmentsTable(this);
  late final $CachedConversationsTable cachedConversations =
      $CachedConversationsTable(this);
  late final $CachedMessagesTable cachedMessages = $CachedMessagesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        pendingRuns,
        pendingMessages,
        pendingAttachments,
        cachedConversations,
        cachedMessages
      ];
}

typedef $$PendingRunsTableCreateCompanionBuilder = PendingRunsCompanion
    Function({
  required String localUlid,
  required String conversationId,
  required String messagesJson,
  Value<String> state,
  Value<int> attempts,
  Value<String?> lastError,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$PendingRunsTableUpdateCompanionBuilder = PendingRunsCompanion
    Function({
  Value<String> localUlid,
  Value<String> conversationId,
  Value<String> messagesJson,
  Value<String> state,
  Value<int> attempts,
  Value<String?> lastError,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$PendingRunsTableReferences
    extends BaseReferences<_$XframeDatabase, $PendingRunsTable, PendingRun> {
  $$PendingRunsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PendingMessagesTable, List<PendingMessage>>
      _pendingMessagesRefsTable(_$XframeDatabase db) =>
          MultiTypedResultKey.fromTable(db.pendingMessages,
              aliasName: $_aliasNameGenerator(
                  db.pendingRuns.localUlid, db.pendingMessages.runLocalUlid));

  $$PendingMessagesTableProcessedTableManager get pendingMessagesRefs {
    final manager =
        $$PendingMessagesTableTableManager($_db, $_db.pendingMessages).filter(
            (f) => f.runLocalUlid.localUlid
                .sqlEquals($_itemColumn<String>('local_ulid')!));

    final cache =
        $_typedResult.readTableOrNull(_pendingMessagesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PendingAttachmentsTable, List<PendingAttachment>>
      _pendingAttachmentsRefsTable(_$XframeDatabase db) =>
          MultiTypedResultKey.fromTable(db.pendingAttachments,
              aliasName: $_aliasNameGenerator(db.pendingRuns.localUlid,
                  db.pendingAttachments.runLocalUlid));

  $$PendingAttachmentsTableProcessedTableManager get pendingAttachmentsRefs {
    final manager =
        $$PendingAttachmentsTableTableManager($_db, $_db.pendingAttachments)
            .filter((f) => f.runLocalUlid.localUlid
                .sqlEquals($_itemColumn<String>('local_ulid')!));

    final cache =
        $_typedResult.readTableOrNull(_pendingAttachmentsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PendingRunsTableFilterComposer
    extends Composer<_$XframeDatabase, $PendingRunsTable> {
  $$PendingRunsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localUlid => $composableBuilder(
      column: $table.localUlid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get conversationId => $composableBuilder(
      column: $table.conversationId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get messagesJson => $composableBuilder(
      column: $table.messagesJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> pendingMessagesRefs(
      Expression<bool> Function($$PendingMessagesTableFilterComposer f) f) {
    final $$PendingMessagesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.localUlid,
        referencedTable: $db.pendingMessages,
        getReferencedColumn: (t) => t.runLocalUlid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PendingMessagesTableFilterComposer(
              $db: $db,
              $table: $db.pendingMessages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> pendingAttachmentsRefs(
      Expression<bool> Function($$PendingAttachmentsTableFilterComposer f) f) {
    final $$PendingAttachmentsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.localUlid,
        referencedTable: $db.pendingAttachments,
        getReferencedColumn: (t) => t.runLocalUlid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PendingAttachmentsTableFilterComposer(
              $db: $db,
              $table: $db.pendingAttachments,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PendingRunsTableOrderingComposer
    extends Composer<_$XframeDatabase, $PendingRunsTable> {
  $$PendingRunsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localUlid => $composableBuilder(
      column: $table.localUlid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get conversationId => $composableBuilder(
      column: $table.conversationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get messagesJson => $composableBuilder(
      column: $table.messagesJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get attempts => $composableBuilder(
      column: $table.attempts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$PendingRunsTableAnnotationComposer
    extends Composer<_$XframeDatabase, $PendingRunsTable> {
  $$PendingRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localUlid =>
      $composableBuilder(column: $table.localUlid, builder: (column) => column);

  GeneratedColumn<String> get conversationId => $composableBuilder(
      column: $table.conversationId, builder: (column) => column);

  GeneratedColumn<String> get messagesJson => $composableBuilder(
      column: $table.messagesJson, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> pendingMessagesRefs<T extends Object>(
      Expression<T> Function($$PendingMessagesTableAnnotationComposer a) f) {
    final $$PendingMessagesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.localUlid,
        referencedTable: $db.pendingMessages,
        getReferencedColumn: (t) => t.runLocalUlid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PendingMessagesTableAnnotationComposer(
              $db: $db,
              $table: $db.pendingMessages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> pendingAttachmentsRefs<T extends Object>(
      Expression<T> Function($$PendingAttachmentsTableAnnotationComposer a) f) {
    final $$PendingAttachmentsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.localUlid,
            referencedTable: $db.pendingAttachments,
            getReferencedColumn: (t) => t.runLocalUlid,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$PendingAttachmentsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.pendingAttachments,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$PendingRunsTableTableManager extends RootTableManager<
    _$XframeDatabase,
    $PendingRunsTable,
    PendingRun,
    $$PendingRunsTableFilterComposer,
    $$PendingRunsTableOrderingComposer,
    $$PendingRunsTableAnnotationComposer,
    $$PendingRunsTableCreateCompanionBuilder,
    $$PendingRunsTableUpdateCompanionBuilder,
    (PendingRun, $$PendingRunsTableReferences),
    PendingRun,
    PrefetchHooks Function(
        {bool pendingMessagesRefs, bool pendingAttachmentsRefs})> {
  $$PendingRunsTableTableManager(_$XframeDatabase db, $PendingRunsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> localUlid = const Value.absent(),
            Value<String> conversationId = const Value.absent(),
            Value<String> messagesJson = const Value.absent(),
            Value<String> state = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PendingRunsCompanion(
            localUlid: localUlid,
            conversationId: conversationId,
            messagesJson: messagesJson,
            state: state,
            attempts: attempts,
            lastError: lastError,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String localUlid,
            required String conversationId,
            required String messagesJson,
            Value<String> state = const Value.absent(),
            Value<int> attempts = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PendingRunsCompanion.insert(
            localUlid: localUlid,
            conversationId: conversationId,
            messagesJson: messagesJson,
            state: state,
            attempts: attempts,
            lastError: lastError,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PendingRunsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {pendingMessagesRefs = false, pendingAttachmentsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (pendingMessagesRefs) db.pendingMessages,
                if (pendingAttachmentsRefs) db.pendingAttachments
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pendingMessagesRefs)
                    await $_getPrefetchedData<PendingRun, $PendingRunsTable,
                            PendingMessage>(
                        currentTable: table,
                        referencedTable: $$PendingRunsTableReferences
                            ._pendingMessagesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PendingRunsTableReferences(db, table, p0)
                                .pendingMessagesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.runLocalUlid == item.localUlid),
                        typedResults: items),
                  if (pendingAttachmentsRefs)
                    await $_getPrefetchedData<PendingRun, $PendingRunsTable,
                            PendingAttachment>(
                        currentTable: table,
                        referencedTable: $$PendingRunsTableReferences
                            ._pendingAttachmentsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PendingRunsTableReferences(db, table, p0)
                                .pendingAttachmentsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.runLocalUlid == item.localUlid),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PendingRunsTableProcessedTableManager = ProcessedTableManager<
    _$XframeDatabase,
    $PendingRunsTable,
    PendingRun,
    $$PendingRunsTableFilterComposer,
    $$PendingRunsTableOrderingComposer,
    $$PendingRunsTableAnnotationComposer,
    $$PendingRunsTableCreateCompanionBuilder,
    $$PendingRunsTableUpdateCompanionBuilder,
    (PendingRun, $$PendingRunsTableReferences),
    PendingRun,
    PrefetchHooks Function(
        {bool pendingMessagesRefs, bool pendingAttachmentsRefs})>;
typedef $$PendingMessagesTableCreateCompanionBuilder = PendingMessagesCompanion
    Function({
  required String localUlid,
  required String runLocalUlid,
  required String payloadJson,
  Value<int> sortOrder,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$PendingMessagesTableUpdateCompanionBuilder = PendingMessagesCompanion
    Function({
  Value<String> localUlid,
  Value<String> runLocalUlid,
  Value<String> payloadJson,
  Value<int> sortOrder,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$PendingMessagesTableReferences extends BaseReferences<
    _$XframeDatabase, $PendingMessagesTable, PendingMessage> {
  $$PendingMessagesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $PendingRunsTable _runLocalUlidTable(_$XframeDatabase db) =>
      db.pendingRuns.createAlias($_aliasNameGenerator(
          db.pendingMessages.runLocalUlid, db.pendingRuns.localUlid));

  $$PendingRunsTableProcessedTableManager get runLocalUlid {
    final $_column = $_itemColumn<String>('run_local_ulid')!;

    final manager = $$PendingRunsTableTableManager($_db, $_db.pendingRuns)
        .filter((f) => f.localUlid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_runLocalUlidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PendingMessagesTableFilterComposer
    extends Composer<_$XframeDatabase, $PendingMessagesTable> {
  $$PendingMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localUlid => $composableBuilder(
      column: $table.localUlid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$PendingRunsTableFilterComposer get runLocalUlid {
    final $$PendingRunsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runLocalUlid,
        referencedTable: $db.pendingRuns,
        getReferencedColumn: (t) => t.localUlid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PendingRunsTableFilterComposer(
              $db: $db,
              $table: $db.pendingRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PendingMessagesTableOrderingComposer
    extends Composer<_$XframeDatabase, $PendingMessagesTable> {
  $$PendingMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localUlid => $composableBuilder(
      column: $table.localUlid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder => $composableBuilder(
      column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$PendingRunsTableOrderingComposer get runLocalUlid {
    final $$PendingRunsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runLocalUlid,
        referencedTable: $db.pendingRuns,
        getReferencedColumn: (t) => t.localUlid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PendingRunsTableOrderingComposer(
              $db: $db,
              $table: $db.pendingRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PendingMessagesTableAnnotationComposer
    extends Composer<_$XframeDatabase, $PendingMessagesTable> {
  $$PendingMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localUlid =>
      $composableBuilder(column: $table.localUlid, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PendingRunsTableAnnotationComposer get runLocalUlid {
    final $$PendingRunsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runLocalUlid,
        referencedTable: $db.pendingRuns,
        getReferencedColumn: (t) => t.localUlid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PendingRunsTableAnnotationComposer(
              $db: $db,
              $table: $db.pendingRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PendingMessagesTableTableManager extends RootTableManager<
    _$XframeDatabase,
    $PendingMessagesTable,
    PendingMessage,
    $$PendingMessagesTableFilterComposer,
    $$PendingMessagesTableOrderingComposer,
    $$PendingMessagesTableAnnotationComposer,
    $$PendingMessagesTableCreateCompanionBuilder,
    $$PendingMessagesTableUpdateCompanionBuilder,
    (PendingMessage, $$PendingMessagesTableReferences),
    PendingMessage,
    PrefetchHooks Function({bool runLocalUlid})> {
  $$PendingMessagesTableTableManager(
      _$XframeDatabase db, $PendingMessagesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> localUlid = const Value.absent(),
            Value<String> runLocalUlid = const Value.absent(),
            Value<String> payloadJson = const Value.absent(),
            Value<int> sortOrder = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PendingMessagesCompanion(
            localUlid: localUlid,
            runLocalUlid: runLocalUlid,
            payloadJson: payloadJson,
            sortOrder: sortOrder,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String localUlid,
            required String runLocalUlid,
            required String payloadJson,
            Value<int> sortOrder = const Value.absent(),
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PendingMessagesCompanion.insert(
            localUlid: localUlid,
            runLocalUlid: runLocalUlid,
            payloadJson: payloadJson,
            sortOrder: sortOrder,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PendingMessagesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({runLocalUlid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (runLocalUlid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.runLocalUlid,
                    referencedTable:
                        $$PendingMessagesTableReferences._runLocalUlidTable(db),
                    referencedColumn: $$PendingMessagesTableReferences
                        ._runLocalUlidTable(db)
                        .localUlid,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PendingMessagesTableProcessedTableManager = ProcessedTableManager<
    _$XframeDatabase,
    $PendingMessagesTable,
    PendingMessage,
    $$PendingMessagesTableFilterComposer,
    $$PendingMessagesTableOrderingComposer,
    $$PendingMessagesTableAnnotationComposer,
    $$PendingMessagesTableCreateCompanionBuilder,
    $$PendingMessagesTableUpdateCompanionBuilder,
    (PendingMessage, $$PendingMessagesTableReferences),
    PendingMessage,
    PrefetchHooks Function({bool runLocalUlid})>;
typedef $$PendingAttachmentsTableCreateCompanionBuilder
    = PendingAttachmentsCompanion Function({
  required String localUlid,
  required String runLocalUlid,
  required String localPath,
  required String mimeType,
  Value<String> state,
  Value<String?> remoteId,
  Value<String?> lastError,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$PendingAttachmentsTableUpdateCompanionBuilder
    = PendingAttachmentsCompanion Function({
  Value<String> localUlid,
  Value<String> runLocalUlid,
  Value<String> localPath,
  Value<String> mimeType,
  Value<String> state,
  Value<String?> remoteId,
  Value<String?> lastError,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

final class $$PendingAttachmentsTableReferences extends BaseReferences<
    _$XframeDatabase, $PendingAttachmentsTable, PendingAttachment> {
  $$PendingAttachmentsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $PendingRunsTable _runLocalUlidTable(_$XframeDatabase db) =>
      db.pendingRuns.createAlias($_aliasNameGenerator(
          db.pendingAttachments.runLocalUlid, db.pendingRuns.localUlid));

  $$PendingRunsTableProcessedTableManager get runLocalUlid {
    final $_column = $_itemColumn<String>('run_local_ulid')!;

    final manager = $$PendingRunsTableTableManager($_db, $_db.pendingRuns)
        .filter((f) => f.localUlid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_runLocalUlidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PendingAttachmentsTableFilterComposer
    extends Composer<_$XframeDatabase, $PendingAttachmentsTable> {
  $$PendingAttachmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localUlid => $composableBuilder(
      column: $table.localUlid, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remoteId => $composableBuilder(
      column: $table.remoteId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$PendingRunsTableFilterComposer get runLocalUlid {
    final $$PendingRunsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runLocalUlid,
        referencedTable: $db.pendingRuns,
        getReferencedColumn: (t) => t.localUlid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PendingRunsTableFilterComposer(
              $db: $db,
              $table: $db.pendingRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PendingAttachmentsTableOrderingComposer
    extends Composer<_$XframeDatabase, $PendingAttachmentsTable> {
  $$PendingAttachmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localUlid => $composableBuilder(
      column: $table.localUlid, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get localPath => $composableBuilder(
      column: $table.localPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mimeType => $composableBuilder(
      column: $table.mimeType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remoteId => $composableBuilder(
      column: $table.remoteId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastError => $composableBuilder(
      column: $table.lastError, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$PendingRunsTableOrderingComposer get runLocalUlid {
    final $$PendingRunsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runLocalUlid,
        referencedTable: $db.pendingRuns,
        getReferencedColumn: (t) => t.localUlid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PendingRunsTableOrderingComposer(
              $db: $db,
              $table: $db.pendingRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PendingAttachmentsTableAnnotationComposer
    extends Composer<_$XframeDatabase, $PendingAttachmentsTable> {
  $$PendingAttachmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localUlid =>
      $composableBuilder(column: $table.localUlid, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get remoteId =>
      $composableBuilder(column: $table.remoteId, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$PendingRunsTableAnnotationComposer get runLocalUlid {
    final $$PendingRunsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runLocalUlid,
        referencedTable: $db.pendingRuns,
        getReferencedColumn: (t) => t.localUlid,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PendingRunsTableAnnotationComposer(
              $db: $db,
              $table: $db.pendingRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PendingAttachmentsTableTableManager extends RootTableManager<
    _$XframeDatabase,
    $PendingAttachmentsTable,
    PendingAttachment,
    $$PendingAttachmentsTableFilterComposer,
    $$PendingAttachmentsTableOrderingComposer,
    $$PendingAttachmentsTableAnnotationComposer,
    $$PendingAttachmentsTableCreateCompanionBuilder,
    $$PendingAttachmentsTableUpdateCompanionBuilder,
    (PendingAttachment, $$PendingAttachmentsTableReferences),
    PendingAttachment,
    PrefetchHooks Function({bool runLocalUlid})> {
  $$PendingAttachmentsTableTableManager(
      _$XframeDatabase db, $PendingAttachmentsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingAttachmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingAttachmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingAttachmentsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> localUlid = const Value.absent(),
            Value<String> runLocalUlid = const Value.absent(),
            Value<String> localPath = const Value.absent(),
            Value<String> mimeType = const Value.absent(),
            Value<String> state = const Value.absent(),
            Value<String?> remoteId = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PendingAttachmentsCompanion(
            localUlid: localUlid,
            runLocalUlid: runLocalUlid,
            localPath: localPath,
            mimeType: mimeType,
            state: state,
            remoteId: remoteId,
            lastError: lastError,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String localUlid,
            required String runLocalUlid,
            required String localPath,
            required String mimeType,
            Value<String> state = const Value.absent(),
            Value<String?> remoteId = const Value.absent(),
            Value<String?> lastError = const Value.absent(),
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PendingAttachmentsCompanion.insert(
            localUlid: localUlid,
            runLocalUlid: runLocalUlid,
            localPath: localPath,
            mimeType: mimeType,
            state: state,
            remoteId: remoteId,
            lastError: lastError,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PendingAttachmentsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({runLocalUlid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (runLocalUlid) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.runLocalUlid,
                    referencedTable: $$PendingAttachmentsTableReferences
                        ._runLocalUlidTable(db),
                    referencedColumn: $$PendingAttachmentsTableReferences
                        ._runLocalUlidTable(db)
                        .localUlid,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$PendingAttachmentsTableProcessedTableManager = ProcessedTableManager<
    _$XframeDatabase,
    $PendingAttachmentsTable,
    PendingAttachment,
    $$PendingAttachmentsTableFilterComposer,
    $$PendingAttachmentsTableOrderingComposer,
    $$PendingAttachmentsTableAnnotationComposer,
    $$PendingAttachmentsTableCreateCompanionBuilder,
    $$PendingAttachmentsTableUpdateCompanionBuilder,
    (PendingAttachment, $$PendingAttachmentsTableReferences),
    PendingAttachment,
    PrefetchHooks Function({bool runLocalUlid})>;
typedef $$CachedConversationsTableCreateCompanionBuilder
    = CachedConversationsCompanion Function({
  required String id,
  Value<String?> title,
  Value<bool> isPinned,
  Value<bool> isArchived,
  required DateTime updatedAt,
  Value<String?> payloadJson,
  Value<int> rowid,
});
typedef $$CachedConversationsTableUpdateCompanionBuilder
    = CachedConversationsCompanion Function({
  Value<String> id,
  Value<String?> title,
  Value<bool> isPinned,
  Value<bool> isArchived,
  Value<DateTime> updatedAt,
  Value<String?> payloadJson,
  Value<int> rowid,
});

final class $$CachedConversationsTableReferences extends BaseReferences<
    _$XframeDatabase, $CachedConversationsTable, CachedConversation> {
  $$CachedConversationsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CachedMessagesTable, List<CachedMessage>>
      _cachedMessagesRefsTable(_$XframeDatabase db) =>
          MultiTypedResultKey.fromTable(db.cachedMessages,
              aliasName: $_aliasNameGenerator(
                  db.cachedConversations.id, db.cachedMessages.conversationId));

  $$CachedMessagesTableProcessedTableManager get cachedMessagesRefs {
    final manager = $$CachedMessagesTableTableManager($_db, $_db.cachedMessages)
        .filter(
            (f) => f.conversationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_cachedMessagesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CachedConversationsTableFilterComposer
    extends Composer<_$XframeDatabase, $CachedConversationsTable> {
  $$CachedConversationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isPinned => $composableBuilder(
      column: $table.isPinned, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnFilters(column));

  Expression<bool> cachedMessagesRefs(
      Expression<bool> Function($$CachedMessagesTableFilterComposer f) f) {
    final $$CachedMessagesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cachedMessages,
        getReferencedColumn: (t) => t.conversationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CachedMessagesTableFilterComposer(
              $db: $db,
              $table: $db.cachedMessages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CachedConversationsTableOrderingComposer
    extends Composer<_$XframeDatabase, $CachedConversationsTable> {
  $$CachedConversationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isPinned => $composableBuilder(
      column: $table.isPinned, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => ColumnOrderings(column));
}

class $$CachedConversationsTableAnnotationComposer
    extends Composer<_$XframeDatabase, $CachedConversationsTable> {
  $$CachedConversationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<bool> get isPinned =>
      $composableBuilder(column: $table.isPinned, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
      column: $table.isArchived, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
      column: $table.payloadJson, builder: (column) => column);

  Expression<T> cachedMessagesRefs<T extends Object>(
      Expression<T> Function($$CachedMessagesTableAnnotationComposer a) f) {
    final $$CachedMessagesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cachedMessages,
        getReferencedColumn: (t) => t.conversationId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CachedMessagesTableAnnotationComposer(
              $db: $db,
              $table: $db.cachedMessages,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CachedConversationsTableTableManager extends RootTableManager<
    _$XframeDatabase,
    $CachedConversationsTable,
    CachedConversation,
    $$CachedConversationsTableFilterComposer,
    $$CachedConversationsTableOrderingComposer,
    $$CachedConversationsTableAnnotationComposer,
    $$CachedConversationsTableCreateCompanionBuilder,
    $$CachedConversationsTableUpdateCompanionBuilder,
    (CachedConversation, $$CachedConversationsTableReferences),
    CachedConversation,
    PrefetchHooks Function({bool cachedMessagesRefs})> {
  $$CachedConversationsTableTableManager(
      _$XframeDatabase db, $CachedConversationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedConversationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedConversationsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedConversationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String?> title = const Value.absent(),
            Value<bool> isPinned = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<String?> payloadJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedConversationsCompanion(
            id: id,
            title: title,
            isPinned: isPinned,
            isArchived: isArchived,
            updatedAt: updatedAt,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            Value<String?> title = const Value.absent(),
            Value<bool> isPinned = const Value.absent(),
            Value<bool> isArchived = const Value.absent(),
            required DateTime updatedAt,
            Value<String?> payloadJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedConversationsCompanion.insert(
            id: id,
            title: title,
            isPinned: isPinned,
            isArchived: isArchived,
            updatedAt: updatedAt,
            payloadJson: payloadJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CachedConversationsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({cachedMessagesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (cachedMessagesRefs) db.cachedMessages
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (cachedMessagesRefs)
                    await $_getPrefetchedData<CachedConversation,
                            $CachedConversationsTable, CachedMessage>(
                        currentTable: table,
                        referencedTable: $$CachedConversationsTableReferences
                            ._cachedMessagesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CachedConversationsTableReferences(db, table, p0)
                                .cachedMessagesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.conversationId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CachedConversationsTableProcessedTableManager = ProcessedTableManager<
    _$XframeDatabase,
    $CachedConversationsTable,
    CachedConversation,
    $$CachedConversationsTableFilterComposer,
    $$CachedConversationsTableOrderingComposer,
    $$CachedConversationsTableAnnotationComposer,
    $$CachedConversationsTableCreateCompanionBuilder,
    $$CachedConversationsTableUpdateCompanionBuilder,
    (CachedConversation, $$CachedConversationsTableReferences),
    CachedConversation,
    PrefetchHooks Function({bool cachedMessagesRefs})>;
typedef $$CachedMessagesTableCreateCompanionBuilder = CachedMessagesCompanion
    Function({
  required String id,
  required String conversationId,
  required int seq,
  required String role,
  required String contentJson,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$CachedMessagesTableUpdateCompanionBuilder = CachedMessagesCompanion
    Function({
  Value<String> id,
  Value<String> conversationId,
  Value<int> seq,
  Value<String> role,
  Value<String> contentJson,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$CachedMessagesTableReferences extends BaseReferences<
    _$XframeDatabase, $CachedMessagesTable, CachedMessage> {
  $$CachedMessagesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $CachedConversationsTable _conversationIdTable(_$XframeDatabase db) =>
      db.cachedConversations.createAlias($_aliasNameGenerator(
          db.cachedMessages.conversationId, db.cachedConversations.id));

  $$CachedConversationsTableProcessedTableManager get conversationId {
    final $_column = $_itemColumn<String>('conversation_id')!;

    final manager =
        $$CachedConversationsTableTableManager($_db, $_db.cachedConversations)
            .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conversationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$CachedMessagesTableFilterComposer
    extends Composer<_$XframeDatabase, $CachedMessagesTable> {
  $$CachedMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get seq => $composableBuilder(
      column: $table.seq, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get contentJson => $composableBuilder(
      column: $table.contentJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$CachedConversationsTableFilterComposer get conversationId {
    final $$CachedConversationsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conversationId,
        referencedTable: $db.cachedConversations,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CachedConversationsTableFilterComposer(
              $db: $db,
              $table: $db.cachedConversations,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CachedMessagesTableOrderingComposer
    extends Composer<_$XframeDatabase, $CachedMessagesTable> {
  $$CachedMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get seq => $composableBuilder(
      column: $table.seq, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get contentJson => $composableBuilder(
      column: $table.contentJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$CachedConversationsTableOrderingComposer get conversationId {
    final $$CachedConversationsTableOrderingComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.conversationId,
            referencedTable: $db.cachedConversations,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$CachedConversationsTableOrderingComposer(
                  $db: $db,
                  $table: $db.cachedConversations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$CachedMessagesTableAnnotationComposer
    extends Composer<_$XframeDatabase, $CachedMessagesTable> {
  $$CachedMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get contentJson => $composableBuilder(
      column: $table.contentJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CachedConversationsTableAnnotationComposer get conversationId {
    final $$CachedConversationsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.conversationId,
            referencedTable: $db.cachedConversations,
            getReferencedColumn: (t) => t.id,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$CachedConversationsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.cachedConversations,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return composer;
  }
}

class $$CachedMessagesTableTableManager extends RootTableManager<
    _$XframeDatabase,
    $CachedMessagesTable,
    CachedMessage,
    $$CachedMessagesTableFilterComposer,
    $$CachedMessagesTableOrderingComposer,
    $$CachedMessagesTableAnnotationComposer,
    $$CachedMessagesTableCreateCompanionBuilder,
    $$CachedMessagesTableUpdateCompanionBuilder,
    (CachedMessage, $$CachedMessagesTableReferences),
    CachedMessage,
    PrefetchHooks Function({bool conversationId})> {
  $$CachedMessagesTableTableManager(
      _$XframeDatabase db, $CachedMessagesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> conversationId = const Value.absent(),
            Value<int> seq = const Value.absent(),
            Value<String> role = const Value.absent(),
            Value<String> contentJson = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedMessagesCompanion(
            id: id,
            conversationId: conversationId,
            seq: seq,
            role: role,
            contentJson: contentJson,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String conversationId,
            required int seq,
            required String role,
            required String contentJson,
            required DateTime createdAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CachedMessagesCompanion.insert(
            id: id,
            conversationId: conversationId,
            seq: seq,
            role: role,
            contentJson: contentJson,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CachedMessagesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({conversationId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (conversationId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.conversationId,
                    referencedTable: $$CachedMessagesTableReferences
                        ._conversationIdTable(db),
                    referencedColumn: $$CachedMessagesTableReferences
                        ._conversationIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$CachedMessagesTableProcessedTableManager = ProcessedTableManager<
    _$XframeDatabase,
    $CachedMessagesTable,
    CachedMessage,
    $$CachedMessagesTableFilterComposer,
    $$CachedMessagesTableOrderingComposer,
    $$CachedMessagesTableAnnotationComposer,
    $$CachedMessagesTableCreateCompanionBuilder,
    $$CachedMessagesTableUpdateCompanionBuilder,
    (CachedMessage, $$CachedMessagesTableReferences),
    CachedMessage,
    PrefetchHooks Function({bool conversationId})>;

class $XframeDatabaseManager {
  final _$XframeDatabase _db;
  $XframeDatabaseManager(this._db);
  $$PendingRunsTableTableManager get pendingRuns =>
      $$PendingRunsTableTableManager(_db, _db.pendingRuns);
  $$PendingMessagesTableTableManager get pendingMessages =>
      $$PendingMessagesTableTableManager(_db, _db.pendingMessages);
  $$PendingAttachmentsTableTableManager get pendingAttachments =>
      $$PendingAttachmentsTableTableManager(_db, _db.pendingAttachments);
  $$CachedConversationsTableTableManager get cachedConversations =>
      $$CachedConversationsTableTableManager(_db, _db.cachedConversations);
  $$CachedMessagesTableTableManager get cachedMessages =>
      $$CachedMessagesTableTableManager(_db, _db.cachedMessages);
}
