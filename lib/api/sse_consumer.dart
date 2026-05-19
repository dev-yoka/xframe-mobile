import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:xframe_mobile/api/agent_event.dart';
import 'package:xframe_mobile/api/generated/xframe_agent/xframe_agent_api.dart';
import 'package:xframe_mobile/api/sse_parser.dart';
import 'package:xframe_mobile/bootstrap.dart';

/// Consumes `GET /runs/:id/stream` with resume via `Last-Event-ID`.
///
/// Honors architecture §3.3: closes on [AppLifecycleState.paused], reopens on
/// [AppLifecycleState.resumed] when a run is still active.
class SseConsumer with WidgetsBindingObserver {
  SseConsumer({
    required XframeAgentApi api,
    this.heartbeatTimeout = const Duration(seconds: 30),
  }) : _api = api;

  final XframeAgentApi _api;
  final Duration heartbeatTimeout;

  final _controller = StreamController<AgentEvent>.broadcast();
  final _parser = SseParser();

  StreamSubscription<List<int>>? _byteSub;
  Response<ResponseBody>? _response;
  String? _runId;
  String? _lastEventId;
  DateTime? _lastHeartbeatAt;
  Timer? _watchdog;
  bool _paused = false;
  bool _disposed = false;

  Stream<AgentEvent> get events => _controller.stream;

  bool get isConnected => _byteSub != null;

  /// Start (or resume) streaming for [runId].
  Future<void> connect(String runId) async {
    if (_disposed) return;
    _runId = runId;
    await _openStream();
  }

  Future<void> _openStream() async {
    final runId = _runId;
    if (runId == null || _disposed || _paused) return;

    await _tearDownStream();

    log.d('SSE connect run=$runId lastEventId=$_lastEventId');
    _response = await _api.openRunStream(
      runId: runId,
      lastEventId: _lastEventId,
    );

    _lastHeartbeatAt = DateTime.now();
    _watchdog?.cancel();
    _watchdog = Timer.periodic(const Duration(seconds: 5), (_) {
      _checkHeartbeat();
    });

    final body = _response!.data;
    if (body == null) {
      return;
    }

    _byteSub = body.stream.listen(
      (bytes) {
        final chunk = utf8.decode(bytes, allowMalformed: true);
        for (final event in _parser.feed(chunk)) {
          _onEvent(event);
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        log.w('SSE stream error', error: error, stackTrace: stackTrace);
        if (!_disposed && !_paused) {
          unawaited(_reconnectAfterDelay());
        }
      },
      onDone: () {
        log.d('SSE stream closed');
        if (!_disposed && !_paused) {
          unawaited(_reconnectAfterDelay());
        }
      },
      cancelOnError: true,
    );
  }

  void _onEvent(AgentEvent event) {
    if (event.id != null) {
      _lastEventId = event.id;
    }

    if (event.isHeartbeat) {
      _lastHeartbeatAt = DateTime.now();
      return;
    }

    _lastHeartbeatAt = DateTime.now();
    _controller.add(event);

    if (event.isTerminal) {
      unawaited(disconnect());
    }
  }

  void _checkHeartbeat() {
    final last = _lastHeartbeatAt;
    if (last == null || _byteSub == null) return;
    if (DateTime.now().difference(last) > heartbeatTimeout) {
      log.w('SSE heartbeat timeout — reconnecting');
      unawaited(_reconnectAfterDelay());
    }
  }

  Future<void> _reconnectAfterDelay() async {
    await _tearDownStream();
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!_disposed && !_paused && _runId != null) {
      await _openStream();
    }
  }

  Future<void> disconnect() async {
    _runId = null;
    await _tearDownStream();
  }

  Future<void> _tearDownStream() async {
    _watchdog?.cancel();
    _watchdog = null;
    await _byteSub?.cancel();
    _byteSub = null;
    _response = null;
  }

  void attachLifecycle() {
    WidgetsBinding.instance.addObserver(this);
  }

  void detachLifecycle() {
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        _paused = true;
        unawaited(_tearDownStream());
      case AppLifecycleState.resumed:
        _paused = false;
        if (_runId != null) {
          unawaited(_openStream());
        }
      case AppLifecycleState.inactive:
        break;
    }
  }

  Future<void> dispose() async {
    _disposed = true;
    detachLifecycle();
    await disconnect();
    await _controller.close();
  }
}
