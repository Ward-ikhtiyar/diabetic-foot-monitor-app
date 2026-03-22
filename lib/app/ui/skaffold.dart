import 'package:bluetooth_projectt/app/constants/assets.dart';
import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/constants.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:bluetooth_projectt/app/routes/routes.dart';
import 'package:bluetooth_projectt/app/utils/loggers.dart';
import 'package:bluetooth_projectt/app/utils/preferences.dart';
import 'package:bluetooth_projectt/features/check_in/presentation/bloc/cubit/check_in_cubit.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/bloc/cubit/device_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Skaffold extends StatelessWidget {
  const Skaffold({
    super.key,
    required this.body,
    this.title,
    this.showArrowBack = true,
    this.showBackground = true,
    this.bottomNavigationBar,
    this.disableListeners = false,
  });
  final Widget body;
  final String? title;
  final bool showArrowBack;
  final bool showBackground;
  final Widget? bottomNavigationBar;
  final bool disableListeners;
  @override
  Widget build(BuildContext context) {
    if (disableListeners) return scaffold();
    return MultiBlocListener(
      listeners: [
        BlocListener<CheckInCubit, CheckInState>(
          listener: (context, state) =>
              decideNextRouteBasedOnCheckIn(context, state),
        ),
        BlocListener<DeviceCubit, DeviceState>(
          listenWhen: (previous, current) =>
              previous.isConnected != current.isConnected,
          listener: (context, state) =>
              decideNextRouteBasedOnDevice(context, state),
        ),
      ],
      child: scaffold(),
    );
  }

  Widget scaffold() {
    return Container(
      decoration: showBackground ? _backgroundDec() : null,
      child: Scaffold(
        bottomNavigationBar: bottomNavigationBar,
        backgroundColor: Colors.transparent,
        appBar: title == null
            ? null
            : AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0, // cleaner look
                leading: showArrowBack ? null : const SizedBox(),
                title: Text(title!, style: AppTextStyles.appBarStyle),
              ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SizedBox.expand(child: Center(child: body)),
          ),
        ),
      ),
    );
  }

  BoxDecoration _backgroundDec() {
    return BoxDecoration(
      color: AppColors.appbackground,
      image: DecorationImage(
        image: AssetImage(Assets.appBackGround),
        fit: BoxFit.cover,
      ),
    );
  }

  decideNextRouteBasedOnDevice(BuildContext context, DeviceState deviceState) {
    final patientInfo = Prefs.getString(Constants.patientKey);
    if (deviceState.isConnected) {
      final isRegiestered = patientInfo != null;
      Navigator.pushReplacementNamed(
        context,
        isRegiestered ? Routes.homeScreen : Routes.userInfoScreen,
      );
    }
    if (deviceState.deviceDisconnected) {
      Navigator.pushReplacementNamed(context, Routes.scanScreen);
    }
  }

  decideNextRouteBasedOnCheckIn(
    BuildContext context,
    CheckInState checkInState,
  ) {
    if (checkInState.isBlueToothOn) {
      Navigator.pushReplacementNamed(context, Routes.scanScreen);
    }
    if (!checkInState.isBlueToothOn) {
      printSuccess("we are her say it then");
      context.read<DeviceCubit>().handleBlueToothOff();
      Navigator.pushReplacementNamed(context, Routes.turnBlueToothOnScreen);
    }
  }
}
