import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/configs.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/status_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScanDeviceInfo extends StatelessWidget {
  const ScanDeviceInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          textAlign: TextAlign.center,
          "Searching for a ${AppConfigs.appName} Device",
          style: AppTextStyles.veryboldHeader.copyWith(
            color: AppColors.appPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 25.sp,
          ),
        ),
        CommonSizes.vSmallerSpace,
        StatusContainer(text: "Scanning via Bluetooth..."),
        CommonSizes.vSmallerSpace,
        ensureDeviceNear(),
      ],
    );
  }

  Widget ensureDeviceNear() {
    return Text(
      textAlign: TextAlign.center,
      "Ensure your device is nearby and turned on.\nThe process may take a few moments.",
      style: AppTextStyles.lightSubtitle,
    );
  }
}
