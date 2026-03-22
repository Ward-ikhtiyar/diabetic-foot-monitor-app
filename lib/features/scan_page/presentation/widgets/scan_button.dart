import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/widgets/custom_button.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/bloc/cubit/device_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({
    super.key,
    required this.disabled,
    required this.noDevice,
    required this.foundDevice,
  });
  final bool disabled;
  final bool noDevice;
  final bool foundDevice;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DeviceCubit>();
    return CustomButton(
      color: foundDevice ? AppColors.darkGreen : null,
      isDisabled: disabled,
      radius: 28.r,
      height: 65,
      title: noDevice
          ? "Try Again"
          : foundDevice
          ? "Connect"
          : "Scanning...",
      onTap: () {
        if (disabled) return;
        if (noDevice) cubit.startScan();
        if (foundDevice) cubit.connect();
      },
    );
  }
}
