import 'package:bluetooth_projectt/features/monitor/presentation/screens/monitor_screen.dart';
import 'package:flutter/material.dart';

class HomeResources {
  static List<Icon> navIconsOutlined = [
    Icon(Icons.home_outlined),
    // Icon(Icons.monitor_heart_outlined),
    Icon(Icons.settings_outlined),
  ];
  static List<Icon> navIconsFilled = [
    Icon(Icons.home),
    // Icon(Icons.monitor_heart),
    Icon(Icons.settings),
  ];
  static List<String> navLabels = [
    "Home",
    // "Monitor",
    "Settings",
  ];
  static List<Widget> screens = [
    MonitorScreen(),
    //  SizedBox(),
    SizedBox(),
  ];
}
