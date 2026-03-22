import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/features/monitor/data/monitor_model.dart';
import 'package:bluetooth_projectt/features/monitor/presentation/resources/enums/monitor_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MonitorPoint extends StatelessWidget {
  final Monitor monitor;

  const MonitorPoint({super.key, required this.monitor});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      offset: Offset(20, 20),
      color: Colors.white,
      elevation: 8,
      itemBuilder: (context) => [
        PopupMenuItem(
          enabled: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                monitor.areaName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              CommonSizes.vSmallestSpace5v,
              Text("Pressure: ${monitor.pressure.toStringAsFixed(1)} kPa"),
              Text("Temps: ${monitor.temperature.toStringAsFixed(1)} °C"),
              CommonSizes.vSmallestSpace5v,
              Text(
                monitor.status.label,
                style: TextStyle(
                  color: monitor.status.color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
      child: AnimatedContainer(
        duration: Durations.medium1,
        width: 25.w,
        height: 25.h,
        decoration: _decoration(),
        child: Center(
          child: AnimatedContainer(
            duration: Durations.medium1,
            width: 15.w,
            height: 15.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: monitor.status.color,
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _decoration() {
    return BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Color(0x40000000),
          offset: Offset(0, 0),
          blurRadius: 4,
          spreadRadius: 0,
        ),
      ],
    );
  }
}
