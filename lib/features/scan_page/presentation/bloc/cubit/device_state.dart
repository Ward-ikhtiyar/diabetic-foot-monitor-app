part of 'device_cubit.dart';

class DeviceState extends Equatable {
  final bool isScanning;
  final List<BluetoothDevice> devices;

  final bool isConnecting;
  final bool isConnected;
  final BluetoothDevice? connectedDevice;
  final bool deviceDisconnected;
  final TempsAndPressuresModel? tempsAndPressures;
  final Map<String, dynamic>? sensorData;
  final String? error;
  final AdvertiserModel? advModel;
  final bool isFetchingDevInfo;
  final BluetoothDevice? targetDev;

  const DeviceState({
    this.targetDev,
    this.advModel,
    this.tempsAndPressures,
    this.isFetchingDevInfo = false,
    this.deviceDisconnected = false,
    this.isScanning = false,
    this.devices = const [],
    this.isConnecting = false,
    this.isConnected = false,
    this.connectedDevice,
    this.sensorData,
    this.error,
  });

  DeviceState copyWith({
    BluetoothDevice? targetDev,
    bool? isFetchingDevInfo,
    AdvertiserModel? advModel,
    TempsAndPressuresModel? tempsAndPressures,
    bool? deviceDisconnected,
    bool? isScanning,
    List<BluetoothDevice>? devices,
    bool? isConnecting,
    bool? isConnected,
    BluetoothDevice? connectedDevice,
    Map<String, dynamic>? sensorData,
    String? error,
  }) {
    return DeviceState(
      targetDev: targetDev ?? this.targetDev,
      isFetchingDevInfo: isFetchingDevInfo ?? this.isFetchingDevInfo,
      advModel: advModel ?? this.advModel,
      tempsAndPressures: tempsAndPressures ?? this.tempsAndPressures,
      deviceDisconnected: deviceDisconnected ?? this.deviceDisconnected,
      isScanning: isScanning ?? this.isScanning,
      devices: devices ?? this.devices,
      isConnecting: isConnecting ?? this.isConnecting,
      isConnected: isConnected ?? this.isConnected,
      connectedDevice: connectedDevice ?? this.connectedDevice,
      sensorData: sensorData ?? this.sensorData,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    targetDev,
    isFetchingDevInfo,
    advModel,
    tempsAndPressures,
    deviceDisconnected,
    isScanning,
    devices,
    isConnecting,
    isConnected,
    connectedDevice,
    sensorData,
    error,
  ];
}
