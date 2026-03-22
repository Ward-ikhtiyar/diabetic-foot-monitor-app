import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:bluetooth_projectt/app/utils/loggers.dart';
import 'package:bluetooth_projectt/features/monitor/data/temps_and_pressures_model.dart';
import 'package:bluetooth_projectt/features/scan_page/data/models/advertiser_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

part 'device_state.dart';

class DeviceCubit extends Cubit<DeviceState> {
  DeviceCubit() : super(DeviceState());
  StreamSubscription? _scanSubscription;
  StreamSubscription? _sensorSubscription;
  StreamSubscription? _batterySubscription;
  StreamSubscription<BluetoothConnectionState>? _deviceSubscription;
  final scanTime = 5;

  void startScan() async {
    try {
      emit(state.copyWith(isScanning: true, devices: []));

      await FlutterBluePlus.startScan(
        withServices: [Guid("FF01"), Guid("180F")],
        timeout: Duration(seconds: scanTime),
      );

      _scanSubscription?.cancel();
      _scanSubscription = FlutterBluePlus.scanResults.listen((results) async {
        final devices = results.map((r) => r.device).toList();
        if (devices.isNotEmpty) await getAdvertiserData(results);
        emit(state.copyWith(devices: devices));
      });
      await Future.delayed(Duration(seconds: scanTime));

      emit(state.copyWith(isScanning: false));
    } catch (e, s) {
      printError(e.toString());
      printError(s.toString());
    }
  }

  Future<void> getAdvertiserData(List<ScanResult> results) async {
    ScanResult? targetR;
    for (ScanResult r in results) {
      final advData = r.advertisementData;

      String tagId = "";
      if (advData.manufacturerData.containsKey(65535)) {
        tagId = advData.manufacturerData[65535]!
            .map((b) => b.toRadixString(16).padLeft(2, '0'))
            .join()
            .toUpperCase();
        targetR = r;
      }

      int batteryLevel = 0;

      Guid batteryServiceUuid = Guid("180f");

      if (advData.serviceData.containsKey(batteryServiceUuid)) {
        List<int> data = advData.serviceData[batteryServiceUuid]!;
        if (data.isNotEmpty) {
          batteryLevel = data.first;
        }
      }

      printSuccess(
        "Found Device: ${advData.advName} | Tag: $tagId | Battery: $batteryLevel%",
      );

      final advModel = AdvertiserModel(
        name: advData.advName,
        tag: tagId,
        currentBatteryPower: batteryLevel,
      );

      emit(state.copyWith(advModel: advModel, targetDev: targetR?.device));
    }
  }

  Future<void> connect() async {
    final device = state.targetDev;
    if (device == null) return;
    printError(" we connecting to device name ${device.advName} ");
    try {
      emit(state.copyWith(isConnecting: true));

      await device.connect(license: License.free);

      await _deviceSubscription?.cancel();

      _deviceSubscription = device.connectionState.listen((connectState) {
        printSuccess("Connection state: $connectState");

        if (connectState == BluetoothConnectionState.connected) {
          emit(
            state.copyWith(
              deviceDisconnected: false,
              isConnecting: false,
              isConnected: true,
              connectedDevice: device,
            ),
          );

          discoverServices(device);
        }

        if (connectState == BluetoothConnectionState.disconnected) {
          emit(
            state.copyWith(
              isConnected: false,
              connectedDevice: null,
              deviceDisconnected: true,
            ),
          );

          _sensorSubscription?.cancel();
        }
      });
    } catch (e) {
      printError(e.toString());
      emit(state.copyWith(isConnecting: false, error: e.toString()));
    }
  }

  Future<void> discoverServices(BluetoothDevice device) async {
    List<BluetoothService> services = await device.discoverServices();

    for (var service in services) {
      if (service.uuid.toString().toUpperCase().contains("FF01")) {
        for (var characteristic in service.characteristics) {
          if (characteristic.uuid.toString().toUpperCase().contains("FF02")) {
            listenToSensor(characteristic);
          }
        }
      }
    }
  }

  Future<void> listenToSensor(BluetoothCharacteristic characteristic) async {
    await characteristic.setNotifyValue(true);

    _sensorSubscription?.cancel();

    _sensorSubscription = characteristic.onValueReceived.listen((value) {
      if (value.isEmpty) return;

      try {
        final dataString = utf8.decode(value);
        printSuccess("Received JSON: $dataString");

        final Map<String, dynamic> sensorData = jsonDecode(dataString);
        final tempsAndPress = TempsAndPressuresModel.fromJson(sensorData);
        printError("${tempsAndPress.toString()} we ewe we");
        emit(
          state.copyWith(
            sensorData: sensorData,
            tempsAndPressures: tempsAndPress,
          ),
        );
      } catch (e) {
        printError("Parsing Error: $e. Raw was: $value");
      }
    }, onDone: () => printError("it has disconnected"));
  }

  handleBlueToothOff() {
    emit(state.copyWith(isConnected: false));
  }

  Future<void> disconnect() async {
    await state.connectedDevice?.disconnect();
    emit(state.copyWith(isConnected: false, connectedDevice: null));
  }
}
