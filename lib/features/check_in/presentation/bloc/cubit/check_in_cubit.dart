import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bluetooth_projectt/app/utils/loggers.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

part 'check_in_state.dart';

class CheckInCubit extends Cubit<CheckInState> {
  CheckInCubit() : super(const CheckInState()) {
    _init();
  }

  StreamSubscription<BluetoothAdapterState>? _bluetoothSub;

  /// Initialize everything
  Future<void> _init() async {
    printSuccess("initing bluetooth service");
    await requestPermissions();
    await _setInitialState();
    _listenToBluetooth();
  }

  /// Request required permissions
  Future<void> requestPermissions() async {
    await Permission.bluetoothScan.request();
    await Permission.bluetoothConnect.request();
    await Permission.bluetooth.request();
    await Permission.location.request();
  }

  /// Get initial Bluetooth state (important for first UI render)
  Future<void> _setInitialState() async {
    final currentState = await FlutterBluePlus.adapterState.first;

    emit(
      state.copyWith(isBlueToothOn: currentState == BluetoothAdapterState.on),
    );
  }

  /// Listen continuously to Bluetooth state changes
  void _listenToBluetooth() {
    _bluetoothSub?.cancel();

    _bluetoothSub = FlutterBluePlus.adapterState.listen((
      BluetoothAdapterState state,
    ) {
      final isOn = state == BluetoothAdapterState.on;
      
      emit(this.state.copyWith(isBlueToothOn: isOn));
    });
  }

  /// Turn Bluetooth ON (Android only)
  Future<void> turnBlueToothOn() async {
    try {
      await FlutterBluePlus.turnOn();
    } catch (e) {
      printError("Error turning Bluetooth on: $e");
    }
  }

  /// Clean up
  @override
  Future<void> close() {
    _bluetoothSub?.cancel();
    return super.close();
  }
}
