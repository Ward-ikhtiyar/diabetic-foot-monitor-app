import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:bluetooth_projectt/app/utils/loggers.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

part 'blue_state.dart';

class BlueCubit extends Cubit<BlueState> {
  BlueCubit() : super(const BlueState());

  StreamSubscription? _scanSubscription;
  StreamSubscription? _sensorSubscription;

  /// Request Bluetooth permissions
  Future<void> requestPermissions() async {
    await Permission.bluetoothScan.request();
    await Permission.bluetoothConnect.request();
    await Permission.bluetooth.request();
    await Permission.location.request();
  }

  void enableBluetooth() {
    FlutterBluePlus.adapterState.listen((state) {
      if (state == BluetoothAdapterState.off) {
        FlutterBluePlus.turnOn();
      }
    });
    startScan();
  }

  /// Start scanning
  void startScan() async {
    await requestPermissions();
    if (!await Permission.bluetoothScan.isGranted) return;
    try {
      emit(state.copyWith(isScanning: true, devices: []));

      await FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));

      _scanSubscription?.cancel();
      _scanSubscription = FlutterBluePlus.scanResults.listen((results) {
        final devices = results.map((r) => r.device).toList();
        printSuccess("we have found $devices");
        emit(state.copyWith(devices: devices, isScanning: false));
      });
    } catch (e, s) {
      printError(e.toString());
      printError(s.toString());
    }
  }

  /// Stop scanning
  void stopScan() {
    FlutterBluePlus.stopScan();
    emit(state.copyWith(isScanning: false));
  }

  /// Connect to device
  Future<void> connect(BluetoothDevice device) async {
    printError(" we connecting to device name ${device.advName} ");
    try {
      emit(state.copyWith(isConnecting: true));

      await device.connect(license: License.free);

      emit(
        state.copyWith(
          isConnecting: false,
          isConnected: true,
          connectedDevice: device,
        ),
      );

      discoverServices(device);
    } catch (e) {
      printError(e.toString());
      emit(state.copyWith(isConnecting: false, error: e.toString()));
    }
  }

  /// Discover services
  Future<void> discoverServices(BluetoothDevice device) async {
    List<BluetoothService> services = await device.discoverServices();

    for (var service in services) {
      for (var characteristic in service.characteristics) {
        /// Example: listen to notify characteristics
        if (characteristic.properties.notify) {
          listenToSensor(characteristic);
        }
      }
    }
  }

  /// Listen to incoming BLE data
  Future<void> listenToSensor(BluetoothCharacteristic characteristic) async {
    await characteristic.setNotifyValue(true);

    _sensorSubscription?.cancel();

    _sensorSubscription = characteristic.lastValueStream.listen((value) {
      final dataString = utf8.decode(value);

      Map<String, dynamic>? sensorData;

      try {
        sensorData = jsonDecode(dataString);
      } catch (_) {}

      emit(state.copyWith(sensorData: sensorData));
    });
  }

  /// Disconnect
  Future<void> disconnect() async {
    await state.connectedDevice?.disconnect();

    emit(state.copyWith(isConnected: false, connectedDevice: null));
  }

  @override
  Future<void> close() {
    _scanSubscription?.cancel();
    _sensorSubscription?.cancel();
    return super.close();
  }
}
