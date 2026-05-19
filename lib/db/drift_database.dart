import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:xframe_mobile/db/outbox_state.dart';

part 'drift_database.g.dart';

/// Offline outbox + conversation cache (architecture §3.4).
class PendingRuns extends Table {
  TextColumn get localUlid => text()();

  TextColumn get conversationId => text()();

  /// JSON array of message payloads for replay.
  TextColumn get messagesJson => text()();

  TextColumn get state =>
      text().withDefault(const Constant('pending'))();

  IntColumn get attempts => integer().withDefault(const Constant(0))();

  TextColumn get lastError => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {localUlid};
}

class PendingMessages extends Table {
  TextColumn get localUlid => text()();

  TextColumn get runLocalUlid =>
      text().references(PendingRuns, #localUlid)();

  /// JSON message body (role, content blocks, attachment refs).
  TextColumn get payloadJson => text()();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {localUlid};
}

class PendingAttachments extends Table {
  TextColumn get localUlid => text()();

  TextColumn get runLocalUlid =>
      text().references(PendingRuns, #localUlid)();

  TextColumn get localPath => text()();

  TextColumn get mimeType => text()();

  TextColumn get state =>
      text().withDefault(const Constant('pending'))();

  TextColumn get remoteId => text().nullable()();

  TextColumn get lastError => text().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {localUlid};
}

class CachedConversations extends Table {
  TextColumn get id => text()();

  TextColumn get title => text().nullable()();

  BoolColumn get isPinned =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get isArchived =>
      boolean().withDefault(const Constant(false))();

  DateTimeColumn get updatedAt => dateTime()();

  /// Full server payload for Phase 4 merge logic.
  TextColumn get payloadJson => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class CachedMessages extends Table {
  TextColumn get id => text()();

  TextColumn get conversationId =>
      text().references(CachedConversations, #id)();

  IntColumn get seq => integer()();

  TextColumn get role => text()();

  TextColumn get contentJson => text()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    PendingRuns,
    PendingMessages,
    PendingAttachments,
    CachedConversations,
    CachedMessages,
  ],
)
class XframeDatabase extends _$XframeDatabase {
  XframeDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'xframe_mobile');
  }

  /// In-memory database for tests.
  factory XframeDatabase.memory() {
    return XframeDatabase(NativeDatabase.memory());
  }

  // --- Outbox (Phase 5 worker consumes these) ---

  Future<void> enqueueRun({
    required String localUlid,
    required String conversationId,
    required String messagesJson,
    DateTime? now,
  }) {
    final timestamp = now ?? DateTime.now().toUtc();
    return into(pendingRuns).insert(
      PendingRunsCompanion.insert(
        localUlid: localUlid,
        conversationId: conversationId,
        messagesJson: messagesJson,
        createdAt: timestamp,
        updatedAt: timestamp,
      ),
    );
  }

  Future<PendingRun?> nextRunnableRun() {
    return (select(pendingRuns)
          ..where(
            (t) => t.state.isIn([
              OutboxRunState.pending.storageValue,
              OutboxRunState.ready.storageValue,
            ]),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<void> updateRunState({
    required String localUlid,
    required OutboxRunState state,
    String? lastError,
    int? attempts,
  }) {
    return (update(pendingRuns)..where((t) => t.localUlid.equals(localUlid)))
        .write(
      PendingRunsCompanion(
        state: Value(state.storageValue),
        lastError: lastError == null ? const Value.absent() : Value(lastError),
        attempts: attempts == null ? const Value.absent() : Value(attempts),
        updatedAt: Value(DateTime.now().toUtc()),
      ),
    );
  }

  Future<int> countPendingRuns() async {
    final count = countAll();
    final query = selectOnly(pendingRuns)..addColumns([count]);
    final row = await query.getSingle();
    return row.read(count) ?? 0;
  }

  // --- Cache (foreground sync in Phase 4) ---

  Future<void> upsertConversation({
    required String id,
    String? title,
    bool isPinned = false,
    bool isArchived = false,
    required DateTime updatedAt,
    String? payloadJson,
  }) {
    return into(cachedConversations).insertOnConflictUpdate(
      CachedConversationsCompanion.insert(
        id: id,
        title: Value(title),
        isPinned: Value(isPinned),
        isArchived: Value(isArchived),
        updatedAt: updatedAt,
        payloadJson: Value(payloadJson),
      ),
    );
  }

  Future<List<CachedConversation>> listCachedConversations() {
    return (select(cachedConversations)
          ..orderBy([
            (t) => OrderingTerm.desc(t.isPinned),
            (t) => OrderingTerm.desc(t.updatedAt),
          ]))
        .get();
  }

  Future<void> upsertCachedMessage({
    required String id,
    required String conversationId,
    required int seq,
    required String role,
    required String contentJson,
    required DateTime createdAt,
  }) {
    return into(cachedMessages).insertOnConflictUpdate(
      CachedMessagesCompanion.insert(
        id: id,
        conversationId: conversationId,
        seq: seq,
        role: role,
        contentJson: contentJson,
        createdAt: createdAt,
      ),
    );
  }

  Future<List<CachedMessage>> messagesForConversation(String conversationId) {
    return (select(cachedMessages)
          ..where((t) => t.conversationId.equals(conversationId))
          ..orderBy([(t) => OrderingTerm.asc(t.seq)]))
        .get();
  }
}
