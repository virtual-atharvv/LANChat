import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:fixnum/fixnum.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/core/utils/logger.dart';
import 'package:lanchat/data/protocol/frame_codec.dart';
import 'package:lanchat/data/protocol/lanchat_pb.dart';
import 'package:lanchat/data/protocol/rate_limiter.dart';
import 'package:lanchat/domain/entities/peer.dart';
import 'package:lanchat/domain/usecases/host_election.dart';

/// Peer-to-peer WebSocket mesh transport with deterministic host-relay failover,
/// 5s heartbeat, per-peer rate limiting, and exponential backoff + jitter reconnect.
final class MeshTransport {
  MeshTransport({
    FrameCodec codec = const FrameCodec(),
    PeerRateLimiter? rateLimiter,
    HostElection election = const HostElection(),
  })  : _codec = codec,
        _rateLimiter = rateLimiter ?? PeerRateLimiter(),
        _election = election;

  final FrameCodec _codec;
  final PeerRateLimiter _rateLimiter;
  final HostElection _election;
  final Random _rng = Random();

  HttpServer? _server;
  int _boundPort = AppConstants.defaultWsPort;
  String? _localPeerId;
  bool _isHostMode = false;
  String? _currentHostId;

  final Map<String, WebSocket> _connections = {};
  final Map<String, DateTime> _lastHeartbeat = {};
  final Map<String, int> _reconnectAttempts = {};
  final Map<String, Timer> _reconnectTimers = {};

  Timer? _heartbeatTimer;
  final StreamController<LanFrame> _inboundController =
      StreamController<LanFrame>.broadcast();

  int get boundPort => _boundPort;
  bool get isHostMode => _isHostMode;
  Stream<LanFrame> get inboundFrames => _inboundController.stream;
  Iterable<String> get connectedPeerIds => _connections.keys;

  Future<int> startServer({
    required String localPeerId,
    int preferredPort = AppConstants.defaultWsPort,
  }) async {
    _localPeerId = localPeerId;
    await stopServer();

    try {
      _server = await HttpServer.bind(InternetAddress.anyIPv4, preferredPort);
    } on SocketException {
      // Port busy: bind ephemeral port
      _server = await HttpServer.bind(InternetAddress.anyIPv4, 0);
    }
    _boundPort = _server!.port;
    AppLogger.info('Transport', 'WebSocket server listening on :$_boundPort');

    _server!.listen((HttpRequest request) async {
      if (request.uri.path == '/lanchat' &&
          WebSocketTransformer.isUpgradeRequest(request)) {
        // ignore: close_sinks
        final ws = await WebSocketTransformer.upgrade(request);
        _attachSocket(ws, remoteHint: request.connectionInfo?.remoteAddress.address);
      } else {
        request.response.statusCode = HttpStatus.notFound;
        await request.response.close();
      }
    });

    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(AppConstants.heartbeatInterval, (_) {
      _sendHeartbeatsAndCheckHost();
    });

    return _boundPort;
  }

  Future<void> connectToPeer(Peer peer) async {
    if (peer.peerId == _localPeerId) return;
    if (_connections.containsKey(peer.peerId)) return;

    final uri = 'ws://${peer.ipAddress}:${peer.port}/lanchat';
    try {
      final ws = await WebSocket.connect(uri).timeout(const Duration(seconds: 4));
      _reconnectAttempts[peer.peerId] = 0;
      _connections[peer.peerId] = ws;
      _lastHeartbeat[peer.peerId] = DateTime.now();
      if (peer.isHost) _currentHostId = peer.peerId;
      _attachSocket(ws, knownPeerId: peer.peerId);
      AppLogger.info('Transport', 'Connected to peer ${AppLogger.redact(peer.peerId)}');
    } catch (e) {
      AppLogger.warn('Transport', 'Connect failed to ${peer.ipAddress}:${peer.port}', e);
      _scheduleReconnect(peer);
    }
  }

  void _attachSocket(WebSocket ws, {String? knownPeerId, String? remoteHint}) {
    String? peerId = knownPeerId;
    ws.listen(
      (dynamic data) {
        if (data is! List<int>) return;
        try {
          final frame = _codec.decode(Uint8List.fromList(data));
          peerId ??= frame.senderId;

          if (!_rateLimiter.allow(frame.senderId)) {
            AppLogger.warn('Transport', 'Rate limit exceeded by ${AppLogger.redact(frame.senderId)}');
            return;
          }

          if (!_connections.containsKey(frame.senderId)) {
            _connections[frame.senderId] = ws;
          }
          _lastHeartbeat[frame.senderId] = DateTime.now();

          if (frame.type == FrameType.heartbeat) return;

          // If acting as relay host, forward room/target frames to other peers
          if (_isHostMode &&
              (frame.type == FrameType.msg ||
                  frame.type == FrameType.typing ||
                  frame.type == FrameType.ack ||
                  frame.type == FrameType.read)) {
            _relayFrame(frame, excludePeerId: frame.senderId);
          }

          if (!_inboundController.isClosed) {
            _inboundController.add(frame);
          }
        } catch (e) {
          AppLogger.warn('Transport', 'Invalid frame from ${remoteHint ?? "peer"}: $e');
          ws.close(4001, 'Invalid frame');
        }
      },
      onDone: () {
        if (peerId != null) {
          _connections.remove(peerId);
          _lastHeartbeat.remove(peerId);
        }
      },
      onError: (_) {
        if (peerId != null) {
          _connections.remove(peerId);
          _lastHeartbeat.remove(peerId);
        }
      },
      cancelOnError: true,
    );
  }

  void sendFrame(LanFrame frame, {String? targetPeerId}) {
    final encoded = _codec.encode(frame);
    if (targetPeerId != null) {
      // ignore: close_sinks
      final ws = _connections[targetPeerId];
      if (ws != null && ws.readyState == WebSocket.open) {
        ws.add(encoded);
      }
      return;
    }

    for (final entry in _connections.entries) {
      if (entry.value.readyState == WebSocket.open) {
        entry.value.add(encoded);
      }
    }
  }

  void _relayFrame(LanFrame frame, {required String excludePeerId}) {
    final encoded = _codec.encode(frame);
    for (final entry in _connections.entries) {
      if (entry.key == excludePeerId) continue;
      if (entry.value.readyState == WebSocket.open) {
        entry.value.add(encoded);
      }
    }
  }

  void setHostMode(bool enabled) {
    _isHostMode = enabled;
    if (enabled) _currentHostId = _localPeerId;
  }

  void _sendHeartbeatsAndCheckHost() {
    final localId = _localPeerId;
    if (localId == null) return;

    final hb = LanFrame()
      ..protocolVersion = AppConstants.protocolVersion
      ..type = FrameType.heartbeat
      ..senderId = localId
      ..lamportClock = Int64.ZERO;
    sendFrame(hb);

    // Check if active host timed out (> 15s)
    if (!_isHostMode && _currentHostId != null) {
      final last = _lastHeartbeat[_currentHostId];
      if (last != null &&
          DateTime.now().difference(last) > AppConstants.hostDeadTimeout) {
        final candidates = <String>[localId, ..._connections.keys]
          ..remove(_currentHostId);
        if (_election.shouldPromoteSelf(
          localPeerId: localId,
          activePeerIds: candidates,
        )) {
          _isHostMode = true;
          _currentHostId = localId;
          AppLogger.info('Election', 'Promoted self to relay host');
        }
      }
    }
  }

  void _scheduleReconnect(Peer peer) {
    _reconnectTimers[peer.peerId]?.cancel();
    final attempt = (_reconnectAttempts[peer.peerId] ?? 0) + 1;
    _reconnectAttempts[peer.peerId] = attempt;

    final expSeconds = min(
      AppConstants.initialReconnectDelay.inSeconds * (1 << min(attempt - 1, 5)),
      AppConstants.maxReconnectDelay.inSeconds,
    );
    final jitterMs = (_rng.nextDouble() * 0.4 - 0.2) * expSeconds * 1000;
    final delay = Duration(
      milliseconds: max(500, (expSeconds * 1000 + jitterMs).round()),
    );

    _reconnectTimers[peer.peerId] = Timer(delay, () => connectToPeer(peer));
  }

  Future<void> stopServer() async {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = null;
    for (final t in _reconnectTimers.values) {
      t.cancel();
    }
    _reconnectTimers.clear();
    for (final ws in _connections.values) {
      await ws.close();
    }
    _connections.clear();
    _lastHeartbeat.clear();
    await _server?.close(force: true);
    _server = null;
  }

  Future<void> dispose() async {
    await stopServer();
    await _inboundController.close();
  }
}
