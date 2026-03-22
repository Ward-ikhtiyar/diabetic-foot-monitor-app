import 'package:bluetooth_projectt/features/monitor/presentation/resources/enums/monitor_enums.dart';

class Monitor {
  final String areaName;
  final double pressure;
  final double temperature;
  final MonitorState status;

  Monitor({
    required this.areaName,
    required this.pressure,
    required this.temperature,
    required this.status,
  });

  factory Monitor.fromJson(Map<String, dynamic> json) {
    return Monitor(
      areaName: json['a'],
      pressure: json['p'].toDouble(),
      temperature: json['t'].toDouble(),
      status: MonitorState.fromString(json['s']),
    );
  }
}
