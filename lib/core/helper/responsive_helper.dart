import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResponsiveHelper {
  final double width;
  final double height;

  ResponsiveHelper(BuildContext context)
      : width = MediaQuery.of(context).size.width,
        height = MediaQuery.of(context).size.height;

  bool get isSmall => width < 340;
  bool get isMedium => width >= 340 && width <= 411;
  bool get isLarge => width > 411;

  double responsiveHeight() {
    if (isSmall) return 85.h;
    if (isMedium) return 75.h;
    return 75.h;
  }

  double responsiveSpacing() {
    if (isSmall) return 12.w;
    if (isMedium) return 20.w;
    return 32.w;
  }

  double responseTop(){
    if (isSmall) return 230.w;
    if (isMedium) return 300.w;
    return 300.w;
  }
//* Add more methods for other dimensions if needed
}
