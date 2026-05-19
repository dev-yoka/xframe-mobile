/// Parsed SSE agent events (architecture §3.3).
class AgentEvent {
  const AgentEvent({
    required this.type,
    required this.runId,
    required this.seq,
    required this.ts,
    required this.data,
    this.id,
  });

  factory AgentEvent.fromJson(Map<String, dynamic> json) {
    return AgentEvent(
      type: json['type'] as String,
      runId: json['run_id'] as String? ?? '',
      seq: json['seq'] as int? ?? 0,
      ts: json['ts'] as String? ?? '',
      data: Map<String, dynamic>.from(
        (json['data'] as Map?)?.cast<String, dynamic>() ?? {},
      ),
      id: json['id'] as String?,
    );
  }

  final String type;
  final String runId;
  final int seq;
  final String ts;
  final Map<String, dynamic> data;
  final String? id;

  String? get deltaText {
    final text = data['text'];
    if (text is String) return text;
    final delta = data['delta'];
    if (delta is String) return delta;
    return null;
  }

  String? get errorMessage {
    final message = data['message'];
    if (message is String) return message;
    return null;
  }

  bool get isTerminal =>
      type == 'v1.run.completed' || type == 'v1.run.error';

  bool get isHeartbeat => type == 'v1.heartbeat';
}
