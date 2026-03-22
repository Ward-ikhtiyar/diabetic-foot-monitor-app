import 'package:bluetooth_projectt/bloc/cubit/blue_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<BlueCubit>().enableBluetooth();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<BlueCubit, BlueState>(
        buildWhen: (previous, current) =>
            previous.isScanning != current.isScanning,
        builder: (context, state) {
          if (state.isScanning) {
            return const Center(child: CircularProgressIndicator());
          }
          return SizedBox.expand(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                state.devices.length,
                (index) => InkWell(
                  onTap: () {
                    context.read<BlueCubit>().connect(state.devices[index]);
                  },
                  child: Text(state.devices[index].advName),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
