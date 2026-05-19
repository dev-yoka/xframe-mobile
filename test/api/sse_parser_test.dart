import 'package:flutter_test/flutter_test.dart';
import 'package:xframe_mobile/api/sse_parser.dart';

void main() {
  test('parses message.delta events', () {
    final parser = SseParser();
    final events = parser.feed(
      'data: {"type":"v1.message.delta","run_id":"run1","seq":1,'
      '"ts":"2026-05-19T00:00:00Z","data":{"text":"Hi"}}\n\n',
    );

    expect(events, hasLength(1));
    expect(events.first.type, 'v1.message.delta');
    expect(events.first.deltaText, 'Hi');
  });

  test('supports multi-line data fields', () {
    final parser = SseParser();
    final events = parser.feed(
      'data: {"type":"v1.run.completed","run_id":"run1","seq":2,'
      '"ts":"2026-05-19T00:00:00Z","data":{}}\n'
      '\n',
    );

    expect(events, hasLength(1));
    expect(events.first.type, 'v1.run.completed');
    expect(events.first.isTerminal, isTrue);
  });

  test('preserves SSE id as event id', () {
    final parser = SseParser();
    final events = parser.feed(
      'id: evt-42\n'
      'data: {"type":"v1.heartbeat","run_id":"run1","seq":0,'
      '"ts":"2026-05-19T00:00:00Z","data":{}}\n\n',
    );

    expect(events.first.id, 'evt-42');
    expect(events.first.isHeartbeat, isTrue);
  });
}
