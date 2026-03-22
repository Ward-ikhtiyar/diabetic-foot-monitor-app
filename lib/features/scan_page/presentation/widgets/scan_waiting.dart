import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/radar_scan.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/scan_device_info.dart';
import 'package:flutter/cupertino.dart';

class ScanWaiting extends StatefulWidget {
  const ScanWaiting({super.key});

  @override
  State<ScanWaiting> createState() => _ScanWaitingState();
}

class _ScanWaitingState extends State<ScanWaiting> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CommonSizes.vBiggestSpace,
        RadarScan(),
        CommonSizes.vSmallSpace,
        ScanDeviceInfo(),
        CommonSizes.vBiggerSpace,
      ],
    );
  }
}
