import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:stress_rant/app.dart';
import 'package:stress_rant/core/binding/binding.dart';
import 'package:stress_rant/feature/splash/controller/splash_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);

  Get.put(SplashController());

  AppBinding().dependencies();

  runApp(const StressRantApp());
}
