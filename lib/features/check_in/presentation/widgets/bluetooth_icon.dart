import 'package:bluetooth_projectt/app/constants/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BluetoothIcon extends StatelessWidget {
  const BluetoothIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(Assets.blueToothIcon, width: 318.w, height: 318.h);
  }
}
