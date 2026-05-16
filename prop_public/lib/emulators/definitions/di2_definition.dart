import 'package:flutter/foundation.dart';
import 'package:universal_ble/universal_ble.dart';
import 'package:prop/emulators/ble_definition.dart';

enum Di2ButtonState { released, shortPress, longPress }

class Di2Definition extends BleDefinition {
  final ValueNotifier<String> data;

  Di2Definition.standalone({required this.data});

  void sendChannelStates(List<Di2ButtonState> states) {}

  @override
  List<String> get serviceUUIDs => const [];

  @override
  List<String> get advertiseServiceUUIDs => const [];

  @override
  List<BleCharacteristic> getCharacteristics(String serviceUUID) => const [];

  @override
  void onWriteRequest(String characteristicUUID, List<int> characteristicData) {}

  @override
  void onNotification(String characteristic, Uint8List bytes) {}
}
