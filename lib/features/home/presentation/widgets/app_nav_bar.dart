import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/features/home/presentation/resources/home_resources.dart';
import 'package:flutter/material.dart';

class AppNavBar extends StatelessWidget {
  const AppNavBar({super.key, required this.currentIndex, required this.onTap});
  final int currentIndex;
  final Function(int) onTap;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      unselectedItemColor: AppColors.hintColor,
      selectedItemColor: AppColors.appPrimary,
      backgroundColor: Colors.white,
      onTap: (value) => onTap(value),
      items: List.generate(HomeResources.screens.length, (i) {
        final outlined = HomeResources.navIconsOutlined;
        final filled = HomeResources.navIconsFilled;
        return BottomNavigationBarItem(
          icon: i != currentIndex ? outlined[i] : filled[i],
          label: HomeResources.navLabels[i],
        );
      }),
    );
  }
}
