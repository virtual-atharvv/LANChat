import 'package:flutter_test/flutter_test.dart';
import 'package:lanchat/core/constants/app_constants.dart';
import 'package:lanchat/data/crypto/crypto_engine.dart';
import 'package:lanchat/data/crypto/sender_keys.dart';
import 'package:lanchat/data/protocol/lanchat_pb.dart';
import 'package:lanchat/data/transport/mesh_transport.dart';
import 'package:lanchat/domain/entities/peer.dart';
import 'dart:typed_data';
import 'package:fixnum/fixnum.dart';

void main() {
  test('Two local MeshTransport peers connect over loopback WebSocket and exchange signed frames', () async {
    final peerA = MeshTransport();
    final peerB = MeshTransport();
    final crypto = CryptoEngine();
    final senderKeysA = SenderKeyStore(crypto);
    final senderKeysB = SenderKeyStore(crypto);

    final portA = await peerA.startServer(localPeerId: 'peer-a', preferredPort: 0);
    await peerB.startServer(localPeerId: 'peer-b', preferredPort: 0);

    final receivedOnA = <LanFrame>[];
    final sub = peerA.inboundFrames.listen(receivedOnA.add);

    await peerB.connectToPeer(
      Peer(
        peerId: 'peer-a',
        displayName: 'Alice',
        avatarColor: 0xFF00D2A0,
        ed25519PublicKey: Uint8List(0),
        fingerprint: '',
        ipAddress: '127.0.0.1',
        port: portA,
        isOnline: true,
        isHost: false,
        hostEpoch: 0,
        lastSeenAt: DateTime.now(),
        discoverySource: DiscoverySource.manualOrQr,
      ),
    );

    final keyB = await senderKeysB.getOrCreateLocalKey(
      roomId: AppConstants.publicLobbyRoomId,
      localPeerId: 'peer-b',
    );
    final enc = await crypto.encryptAead(
      key: keyB,
      plaintext: Uint8List.fromList('ping-mesh'.codeUnits),
      roomId: AppConstants.publicLobbyRoomId,
      senderId: 'peer-b',
      messageId: '01JTESTMESH000000000000001',
    );

    final msg = MsgPayload()
      ..messageId = '01JTESTMESH000000000000001'
      ..roomId = AppConstants.publicLobbyRoomId
      ..nonce = enc.nonce
      ..ciphertext = enc.ciphertext;

    final frame = LanFrame()
      ..protocolVersion = AppConstants.protocolVersion
      ..type = FrameType.msg
      ..senderId = 'peer-b'
      ..lamportClock = Int64(1)
      ..payload = msg.writeToBuffer();

    peerB.sendFrame(frame, targetPeerId: 'peer-a');
    await Future<void>.delayed(const Duration(milliseconds: 200));

    expect(receivedOnA.length, 1);
    final inboundMsg = MsgPayload.fromBuffer(receivedOnA.first.payload);
    final keyA = await senderKeysA.getPeerSenderKey(
      roomId: AppConstants.publicLobbyRoomId,
      senderId: 'peer-b',
    );
    final clear = await crypto.decryptAead(
      key: keyA!,
      nonce: Uint8List.fromList(inboundMsg.nonce),
      ciphertextWithMac: Uint8List.fromList(inboundMsg.ciphertext),
      roomId: AppConstants.publicLobbyRoomId,
      senderId: 'peer-b',
      messageId: inboundMsg.messageId,
    );
    expect(String.fromCharCodes(clear), 'ping-mesh');

    await sub.cancel();
    await peerA.dispose();
    await peerB.dispose();
  });
}
