import 'dart:convert';

import 'package:xframe_mobile/api/agent_event.dart';

/// Incremental SSE parser for `text/event-stream` bodies.
class SseParser {
  SseParser();

  final StringBuffer _buffer = StringBuffer();
  String? _eventId;
  final List<String> _dataLines = [];

  /// Feed decoded UTF-8 text; returns fully parsed events in order.
  List<AgentEvent> feed(String chunk) {
    _buffer.write(chunk);
    final text = _buffer.toString();
    final events = <AgentEvent>[];

    var start = 0;
    while (true) {
      final lf = text.indexOf('\n', start);
      if (lf < 0) {
        _buffer
          ..clear()
          ..write(text.substring(start));
        break;
      }

      var line = text.substring(start, lf);
      start = lf + 1;
      if (line.endsWith('\r')) {
        line = line.substring(0, line.length - 1);
      }

      if (line.isEmpty) {
        final parsed = _flushEvent();
        if (parsed != null) {
          events.add(parsed);
        }
        continue;
      }

      if (line.startsWith(':')) {
        continue;
      }

      final colon = line.indexOf(':');
      if (colon < 0) continue;

      final field = line.substring(0, colon);
      var value = line.substring(colon + 1);
      if (value.startsWith(' ')) {
        value = value.substring(1);
      }

      switch (field) {
        case 'id':
          _eventId = value;
        case 'event':
          break;
        case 'data':
          _dataLines.add(value);
      }
    }

    return events;
  }

  AgentEvent? _flushEvent() {
    if (_dataLines.isEmpty && _eventId == null) {
      return null;
    }

    final dataPayload = _dataLines.join('\n');
    _dataLines.clear();

    AgentEvent? event;
    if (dataPayload.isNotEmpty) {
      try {
        final json = jsonDecode(dataPayload) as Map<String, dynamic>;
        event = AgentEvent.fromJson(json);
        if (_eventId != null && event.id == null) {
          event = AgentEvent(
            type: event.type,
            runId: event.runId,
            seq: event.seq,
            ts: event.ts,
            data: event.data,
            id: _eventId,
          );
        }
      } on Object {
        event = null;
      }
    }

    _eventId = null;
    return event;
  }
}
