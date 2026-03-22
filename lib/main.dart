import 'package:bluetooth_projectt/app/routes/app_router.dart';
import 'package:bluetooth_projectt/app/utils/preferences.dart';

import 'package:bluetooth_projectt/bloc/cubit/blue_cubit.dart' show BlueCubit;
import 'package:bluetooth_projectt/features/check_in/presentation/bloc/cubit/check_in_cubit.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/bloc/cubit/device_cubit.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/bloc/cubit/user_info_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Prefs.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CheckInCubit()),
        BlocProvider(create: (context) => DeviceCubit()),
        BlocProvider(create: (context) => BlueCubit()),
        BlocProvider(create: (context) => UserInfoCubit()),
      ],
      child: ScreenUtilInit(
        designSize: Size(390, 884),
        builder: (context, child) {
          return MaterialApp(
            onGenerateRoute: AppRouter.generateRoute,
            theme: ThemeData(fontFamily: "PlusJakartaSans"),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
