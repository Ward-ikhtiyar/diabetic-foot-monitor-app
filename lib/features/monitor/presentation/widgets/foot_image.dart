import 'package:bluetooth_projectt/app/constants/assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FootImage extends StatelessWidget {
  const FootImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(end: 40.sp),
      child: Image.asset(
        Assets.foot,
        width: 290.w,
        height: 290.h,
        fit: BoxFit.cover,
      ),
    );
  }
}
