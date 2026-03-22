import 'package:bluetooth_projectt/app/ui/skaffold.dart';
import 'package:bluetooth_projectt/app/utils/loggers.dart';
import 'package:bluetooth_projectt/features/home/presentation/bloc/cubit/home_cubit.dart';
import 'package:bluetooth_projectt/features/home/presentation/resources/home_resources.dart';
import 'package:bluetooth_projectt/features/home/presentation/widgets/app_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        printSuccess("rebuilding ${state.selectedIndex}");
        return Skaffold(
          bottomNavigationBar: AppNavBar(
            onTap: (i) => context.read<HomeCubit>().setNavIndex(i),
            currentIndex: state.selectedIndex,
          ),
          body: HomeResources.screens[state.selectedIndex],
        );
      },
    );
  }
}
