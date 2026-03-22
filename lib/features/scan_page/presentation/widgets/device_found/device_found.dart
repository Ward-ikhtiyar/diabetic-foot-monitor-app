import 'package:bluetooth_projectt/features/scan_page/presentation/bloc/cubit/device_cubit.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/device_found/device_card.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/device_found/fetch_info_waiting.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/device_found/scan_success.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceFound extends StatelessWidget {
  const DeviceFound({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeviceCubit, DeviceState>(
      builder: (context, state) {
        if (state.isFetchingDevInfo) return FetchInfoWaiting();
        if (state.advModel == null) return SizedBox();
        return Column(
          children: [
            HeaderSection(),
            DeviceCard(advModel: state.advModel!),
          ],
        );
      },
    ).animate().shimmer().slide(
      duration: Durations.medium1,
      begin: Offset(0, 0),
      end: Offset(0, -0.01),
    );
  }
}
