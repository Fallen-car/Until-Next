import 'dart:typed_data';

sealed class TransportEvent {
  const TransportEvent();
}

final class PeerDiscovered extends TransportEvent {
  const PeerDiscovered({
    required this.transportId,
    required this.rssi,
  });

  final String transportId;
  final int rssi;
}

final class PeerConnected extends TransportEvent {
  const PeerConnected(this.linkId);

  final String linkId;
}

final class PeerDisconnected extends TransportEvent {
  const PeerDisconnected(this.linkId);

  final String linkId;
}

final class FrameReceived extends TransportEvent {
  const FrameReceived({
    required this.linkId,
    required this.bytes,
  });

  final String linkId;
  final Uint8List bytes;
}

abstract interface class BleTransport {
  Stream<TransportEvent> get events;

  Future<void> startScanning();

  Future<void> startAdvertising(Uint8List rendezvousToken);

  Future<String> connect(String transportId);

  Future<void> send(String linkId, Uint8List opaqueFrame);

  Future<void> disconnect(String linkId);

  Future<void> stop();
}
