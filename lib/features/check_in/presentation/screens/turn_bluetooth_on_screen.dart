import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/ui/skaffold.dart';
import 'package:bluetooth_projectt/features/check_in/presentation/widgets/blue_required_text.dart';
import 'package:bluetooth_projectt/features/check_in/presentation/widgets/bluetooth_icon.dart';
import 'package:bluetooth_projectt/features/check_in/presentation/widgets/turn_blue_on_button.dart';
import 'package:flutter/material.dart';

class TurnBlueToothOn extends StatelessWidget {
  const TurnBlueToothOn({super.key});

  @override
  Widget build(BuildContext context) {
    return Skaffold(
      title: "Check-in",
      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            BluetoothIcon(),
            CommonSizes.vSmallerSpace,
            BlueRequiredText(),
            CommonSizes.vSmallerSpace,
            TurnBlueOnButton(),
            CommonSizes.vBigSpace,
          ],
        ),
      ),
    );
  }
}
