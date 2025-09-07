import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:moonlight_social_app/config/routes.dart';
import 'package:moonlight_social_app/feature/dashboard/cubit/dashboard_cubit.dart';
import 'package:moonlight_social_app/feature/dashboard/ui/dashboard_page.dart';
import 'package:moonlight_social_app/feature/finder/cubit/finder_cubit.dart';
import 'package:moonlight_social_app/feature/finder/ui/finder_page.dart';
import 'package:moonlight_social_app/feature/onboard/cubit/onboard_cubit.dart';
import 'package:moonlight_social_app/feature/onboard/ui/onboard_page.dart';
import 'package:moonlight_social_app/feature/splash/cubit/splash_cubit.dart';
import 'package:moonlight_social_app/feature/splash/ui/splash_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (_, __) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Moonlight Social App",
        onGenerateRoute: (RouteSettings settings) {
          switch (settings.name) {
            case Routes.splash:
              return CupertinoPageRoute(
                builder: (context) => BlocProvider(
                  create: (context) => SplashCubit()..initCubit(),
                  child: const SplashPage(),
                ),
              );
            case Routes.onboard:
              return CupertinoPageRoute(
                builder: (context) => BlocProvider(
                  create: (context) => OnBoardCubit()..initCubit(),
                  child: const OnBoardPage(),
                ),
              );

            case Routes.finder:
              return CupertinoPageRoute(
                builder: (context) => BlocProvider(
                  create: (context) => FinderCubit()..initCubit(),
                  child: const FinderPage(),
                ),
              );

            case Routes.dashboard:
              return CupertinoPageRoute(
                builder: (context) => BlocProvider(
                  create: (context) => DashboardCubit()..changePage(0),
                  child: const DashboardPage(),
                ),
              );
            default:
              return CupertinoPageRoute(
                builder: (context) => BlocProvider(
                  create: (context) => SplashCubit()..initCubit(),
                  child: const SplashPage(),
                ),
              );
          }
        },
      ),
    );
  }
}
