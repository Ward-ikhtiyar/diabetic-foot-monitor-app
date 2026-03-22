import 'package:bluetooth_projectt/features/monitor/data/monitor_model.dart';
import 'package:bluetooth_projectt/features/monitor/presentation/widgets/monitor_point.dart';
import 'package:flutter/widgets.dart';

List<Positioned> overLayingMontiors(
  double width,
  double height,
  List<Monitor> monitors,
) => [
  buildPoint(
    x: 0.45,
    y: 0.85,
    width: width,
    height: height,
    monitor: monitors[0],
  ),
  buildPoint(
    x: 0.5,
    y: 0.4,
    width: width,
    height: height,
    monitor: monitors[1],
  ),
];
Positioned buildPoint({
  required double x, // % from left (0 → 1)
  required double y, // % from top (0 → 1)
  required double width,
  required double height,
  required Monitor monitor,
}) {
  return Positioned(
    left: x * width,
    top: y * height,
    child: MonitorPoint(monitor: monitor),
  );
}
