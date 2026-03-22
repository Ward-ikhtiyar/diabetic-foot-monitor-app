import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/widgets/custom_button.dart';
import 'package:bluetooth_projectt/features/check_in/presentation/bloc/cubit/check_in_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TurnBlueOnButton extends StatelessWidget {
  const TurnBlueOnButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      color: AppColors.bluetoothColor,
      title: "Turn Bluetooth ON",
      onTap: () {
        context.read<CheckInCubit>().turnBlueToothOn();
      },
    );
  }
}
