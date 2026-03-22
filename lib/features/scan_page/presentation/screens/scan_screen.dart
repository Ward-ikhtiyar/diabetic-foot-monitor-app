import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/ui/skaffold.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/bloc/cubit/device_cubit.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/device_found/device_found.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/no_device_found.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/scan_button.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/scan_waiting.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DeviceCubit>().startScan();
  }

  @override
  Widget build(BuildContext context) {
    return Skaffold(
      title: 'Find Device',
      body: BlocBuilder<DeviceCubit, DeviceState>(
        builder: (context, state) {
          final noDeviceFound = state.devices.isEmpty && !state.isScanning;
          final isScan = state.isScanning && state.devices.isEmpty;
          final deviceFound = state.devices.isNotEmpty;
          return SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (isScan) ScanWaiting(),
                if (noDeviceFound) NoDeviceFound(),
                if (deviceFound) DeviceFound(),
                CommonSizes.vBiggestSpace,
                ScanButton(
                  disabled: isScan,
                  noDevice: noDeviceFound,
                  foundDevice: deviceFound,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
