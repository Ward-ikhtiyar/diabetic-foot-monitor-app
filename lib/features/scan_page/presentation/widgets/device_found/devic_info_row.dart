// Header Section (checkmark + title + subtitle)

// Device Info Row (ID + Battery)
import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:bluetooth_projectt/app/widgets/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeviceInfoRow extends StatelessWidget {
  const DeviceInfoRow({super.key, required this.id, required this.battery});

  final String id;
  final String battery;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        deviceInfoCard("ID TAG", id, Icons.fingerprint),
        deviceInfoCard("BATTERY", battery, Icons.power_settings_new_sharp),
      ],
    );
  }

  Widget deviceInfoCard(String name, String value, IconData icon) {
    return CustomContainer(
      radius: 12.r,
      padding: EdgeInsets.symmetric(horizontal: 30.sp, vertical: 15.sp),
      background: AppColors.textFieldBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15.r, color: AppColors.appSecondaryDark),
              CommonSizes.hTheSmallestSpace,
              Text(
                name,
                style: AppTextStyles.boldGrey.copyWith(fontSize: 10.sp),
              ),
            ],
          ),
          CommonSizes.vSmallestSpace5v,
          Text(value, style: AppTextStyles.boldBody),
        ],
      ),
    );
  }
}
