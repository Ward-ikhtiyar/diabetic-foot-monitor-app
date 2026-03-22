part of 'blue_cubit.dart';

class BlueState extends Equatable {
  final bool isScanning;
  final bool isConnecting;
  final bool isConnected;

  final List<BluetoothDevice> devices;
  final BluetoothDevice? connectedDevice;

  final Map<String, dynamic>? sensorData;

  final String? error;

  const BlueState({
    this.isScanning = false,
    this.isConnecting = false,
    this.isConnected = false,
    this.devices = const [],
    this.connectedDevice,
    this.sensorData,
    this.error,
  });

  BlueState copyWith({
    bool? isScanning,
    bool? isConnecting,
    bool? isConnected,
    List<BluetoothDevice>? devices,
    BluetoothDevice? connectedDevice,
    Map<String, dynamic>? sensorData,
    String? error,
  }) {
    return BlueState(
      isScanning: isScanning ?? this.isScanning,
      isConnecting: isConnecting ?? this.isConnecting,
      isConnected: isConnected ?? this.isConnected,
      devices: devices ?? this.devices,
      connectedDevice: connectedDevice ?? this.connectedDevice,
      sensorData: sensorData ?? this.sensorData,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
        isScanning,
        isConnecting,
        isConnected,
        devices,
        connectedDevice,
        sensorData,
        error,
      ];
}
