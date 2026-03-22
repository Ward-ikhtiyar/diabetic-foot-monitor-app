import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:bluetooth_projectt/app/utils/loggers.dart';
import 'package:bluetooth_projectt/app/widgets/custom_container.dart';
import 'package:bluetooth_projectt/features/monitor/presentation/resources/lists/overlaying_monitors.dart';
import 'package:bluetooth_projectt/features/monitor/presentation/widgets/foot_image.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/bloc/cubit/device_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FootMonitor extends StatelessWidget {
  const FootMonitor({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        title(),
        CommonSizes.vSmallestSpace5v,
        BlocBuilder<DeviceCubit, DeviceState>(
          builder: (context, state) {
            return CustomContainer(
              child: SizedBox(
                height: 290.h,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final height = constraints.maxHeight;
                    printSuccess("width: $width, height: $height");
                    return Stack(
                      children: [
                        const Positioned.fill(child: FootImage()),
                        if (state.tempsAndPressures != null)
                          ...overLayingMontiors(
                            width,
                            height,
                            state.tempsAndPressures!.monitors,
                          ),
                      ],
                    );
                  },
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget title() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.sp),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Active Foot Scan",
            style: AppTextStyles.veryboldHeader.copyWith(fontSize: 32.sp),
          ),
          CommonSizes.vSmallestSpace5v,
          Text(
            'Real-time pressure and thermal analysis from smart insoles',
            style: AppTextStyles.lightSubtitle.copyWith(fontSize: 20.sp),
          ),
        ],
      ),
    );
  }
}
