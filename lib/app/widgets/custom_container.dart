import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    required this.child,
    this.withPadding = true,
    this.padding,
    this.background,
    this.radius,
  });
  final double? radius;
  final Widget child;
  final bool withPadding;
  final EdgeInsets? padding;
  final Color? background;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: AlignmentGeometry.center,
      padding: withPadding
          ? padding ?? EdgeInsets.symmetric(vertical: 32.sp, horizontal: 40.sp)
          : null,
      decoration: _decoration(),
      child: child,
    );
  }

  BoxDecoration _decoration() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(radius??32.r),
      color: background ?? Colors.white,
    );
  }
}
