import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:stress_rant/core/binding/binding.dart';
import 'package:stress_rant/core/utils/app_colors.dart';

import 'feature/splash/screens/splash_screen.dart';

class StressRantApp extends StatelessWidget {
  const StressRantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(440, 956),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          theme: ThemeData(
            textSelectionTheme: TextSelectionThemeData(
              cursorColor: AppColors.primaryColor,
              selectionColor: AppColors.primaryColor,
              selectionHandleColor: AppColors.primaryColor
            )
          ),
          debugShowCheckedModeBanner: false,
          title: 'Stress Rant',
          home: SplashScreen(),
          initialBinding: AppBinding(),
          locale: const Locale("en", "US"),
          fallbackLocale: const Locale("en", "US"),
        );
      },
    );
  }
}
