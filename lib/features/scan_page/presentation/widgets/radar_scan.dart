import 'dart:math';

import 'package:bluetooth_projectt/app/constants/assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RadarScan extends StatelessWidget {
  const RadarScan({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: pi * 4), // full rotation
          duration: Duration(seconds: 5),
          builder: (_, angle, __) => Transform.rotate(
            angle: angle,
            alignment: Alignment.center,
            child: Image.asset(
              Assets.radarScan,
              width: 285.w,
              height: 285.h,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
}
