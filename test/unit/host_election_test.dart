import 'package:flutter_test/flutter_test.dart';
import 'package:lanchat/domain/usecases/host_election.dart';

void main() {
  const election = HostElection();

  group('HostElection', () {
    test('deterministically selects lowest peerId across all nodes', () {
      final peersAView = ['03c', '01a', '02b'];
      final peersBView = ['02b', '03c', '01a'];

      expect(election.electHost(peersAView), '01a');
      expect(election.electHost(peersBView), '01a');
      expect(
        election.shouldPromoteSelf(localPeerId: '01a', activePeerIds: peersAView),
        isTrue,
      );
      expect(
        election.shouldPromoteSelf(localPeerId: '02b', activePeerIds: peersAView),
        isFalse,
      );
    });
  });
}
