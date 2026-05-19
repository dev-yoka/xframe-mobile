import 'package:flutter_test/flutter_test.dart';
import 'package:ulid/ulid.dart';
import 'package:xframe_mobile/db/drift_database.dart';
import 'package:xframe_mobile/db/outbox_state.dart';

void main() {
  late XframeDatabase db;

  setUp(() {
    db = XframeDatabase.memory();
  });

  tearDown(() async {
    await db.close();
  });

  test('enqueueRun and nextRunnableRun FIFO', () async {
    final first = Ulid().toString();
    final second = Ulid().toString();

    await db.enqueueRun(
      localUlid: first,
      conversationId: 'conv-1',
      messagesJson: '[]',
      now: DateTime.utc(2026, 5, 19, 10),
    );
    await db.enqueueRun(
      localUlid: second,
      conversationId: 'conv-2',
      messagesJson: '[]',
      now: DateTime.utc(2026, 5, 19, 11),
    );

    final next = await db.nextRunnableRun();
    expect(next?.localUlid, first);
  });

  test('updateRunState persists failure metadata', () async {
    final id = Ulid().toString();
    await db.enqueueRun(
      localUlid: id,
      conversationId: 'conv-1',
      messagesJson: '[]',
    );

    await db.updateRunState(
      localUlid: id,
      state: OutboxRunState.failed,
      lastError: 'network',
      attempts: 2,
    );

    final row = await (db.select(db.pendingRuns)
          ..where((t) => t.localUlid.equals(id)))
        .getSingle();
    expect(row.state, OutboxRunState.failed.storageValue);
    expect(row.lastError, 'network');
    expect(row.attempts, 2);
  });

  test('upsertConversation and listCachedConversations', () async {
    await db.upsertConversation(
      id: '01CONV',
      title: 'Pricing review',
      isPinned: true,
      updatedAt: DateTime.utc(2026, 5, 19, 12),
    );

    final rows = await db.listCachedConversations();
    expect(rows, hasLength(1));
    expect(rows.first.title, 'Pricing review');
    expect(rows.first.isPinned, isTrue);
  });

  test('upsertCachedMessage orders by seq', () async {
    await db.upsertConversation(
      id: '01CONV',
      updatedAt: DateTime.utc(2026, 5, 19),
    );
    await db.upsertCachedMessage(
      id: 'm2',
      conversationId: '01CONV',
      seq: 2,
      role: 'assistant',
      contentJson: '{"text":"b"}',
      createdAt: DateTime.utc(2026, 5, 19, 1),
    );
    await db.upsertCachedMessage(
      id: 'm1',
      conversationId: '01CONV',
      seq: 1,
      role: 'user',
      contentJson: '{"text":"a"}',
      createdAt: DateTime.utc(2026, 5, 19),
    );

    final messages = await db.messagesForConversation('01CONV');
    expect(messages.map((m) => m.id), ['m1', 'm2']);
  });
}
