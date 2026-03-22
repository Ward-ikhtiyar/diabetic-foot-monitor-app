import 'package:bluetooth_projectt/app/constants/assets.dart';
import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:bluetooth_projectt/app/widgets/custom_container.dart';
import 'package:bluetooth_projectt/features/scan_page/data/models/advertiser_model.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/device_found/devic_info_row.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/status_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeviceCard extends StatelessWidget {
  const DeviceCard({super.key, required this.advModel});
  final AdvertiserModel advModel;
  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      padding: EdgeInsets.symmetric(vertical: 32.sp, horizontal: 30.sp),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "DETECTED HARDWARE",
                    style: AppTextStyles.boldGrey.copyWith(fontSize: 10.sp),
                  ),
                  CommonSizes.vSmallestSpace5v,
                  Text(advModel.name, style: AppTextStyles.blueHeader),
                ],
              ),

              StatusContainer(
                animateDot: false,
                backgroundColor: AppColors.darkGreen.withValues(alpha: 0.25),
                width: 115.w,
                height: 30.h,
                text: "CONNECTABLE",
                dotColor: AppColors.darkGreen,
                textColor: AppColors.darkGreen,
              ),
            ],
          ),

          CommonSizes.vSmallestSpace,
          SizedBox(
            height: 150.h,
            child: Image.asset(Assets.deviceSketch, fit: BoxFit.cover),
          ),
          CommonSizes.vPluSmallerSpace,
          DeviceInfoRow(
            id: "#${advModel.tag}",
            battery: "${advModel.currentBatteryPower}%",
          ),
        ],
      ),
    );
  }
}
