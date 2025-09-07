import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonlight_social_app/config/app.dart';
import 'package:moonlight_social_app/shared/utils/constant/app_colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: AppColors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) async => runApp(const MyApp()));
}
