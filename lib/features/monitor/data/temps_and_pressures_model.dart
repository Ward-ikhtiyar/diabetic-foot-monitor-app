import 'package:bluetooth_projectt/features/monitor/data/monitor_model.dart';

class TempsAndPressuresModel {
  final List<Monitor> monitors;
  const TempsAndPressuresModel({required this.monitors});
  factory TempsAndPressuresModel.fromJson(Map<String, dynamic> json) {
    return TempsAndPressuresModel(
      monitors: json['m'] is List
          ? (json['m'] as List).map((m) => Monitor.fromJson(m)).toList()
          : [],
    );
  }
}
