import 'package:bluetooth_projectt/app/routes/routes.dart';
import 'package:bluetooth_projectt/features/check_in/presentation/screens/splash_screen.dart';
import 'package:bluetooth_projectt/features/check_in/presentation/screens/turn_bluetooth_on_screen.dart';
import 'package:bluetooth_projectt/features/home/presentation/bloc/cubit/home_cubit.dart';
import 'package:bluetooth_projectt/features/home/presentation/screens/home_screen.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/screens/scan_screen.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/screens/user_info_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );

      case Routes.turnBlueToothOnScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const TurnBlueToothOn(),
        );

      case Routes.scanScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const ScanScreen(),
        );

      case Routes.userInfoScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const UserInfoScreen(),
        );

      case Routes.homeScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (context) => HomeCubit(),
            child: const HomeScreen(),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
