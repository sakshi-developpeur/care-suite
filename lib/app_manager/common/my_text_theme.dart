





import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/material.dart';
import '../utils/app_color.dart';

double fontSizeResponsive(double baseSize) {
  final screenWidth = ScreenUtil().screenWidth;

  if (screenWidth <= 400) {
    // Small phones
    return baseSize.sp;
  } else if (screenWidth <= 600) {
    // Large phones / small tablets
    return (baseSize + 1).sp;
  } else if (screenWidth <= 900) {
    // Mid-size tablets
    return (baseSize + 2).sp;
  } else {
    // Large tablets or desktops
    return (baseSize + 2.5).sp;
  }
}




class MyTextTheme {
  // Shortcut creator for bold text
  static TextStyle bold(double size, Color color) => TextStyle(
    fontSize: fontSizeResponsive(size),
    color: color,
    fontWeight: FontWeight.w600,
  );

  // Shortcut creator for normal text
  static TextStyle normal(double size, Color color) => TextStyle(
    fontSize: fontSizeResponsive(size),
    color: color,
    fontWeight: FontWeight.normal,
  );

  // textSecondary Bold
  static final extraLargeWCB = bold(27, AppColor.textSecondary);
  static final veryLargeWCB = bold(22, AppColor.textSecondary);
  static final largeWCB = bold(16, AppColor.textSecondary);
  static final mediumWCB = bold(14, AppColor.textSecondary);
  static final smallWCB = bold(12, AppColor.textSecondary);

  // textSecondary Normal
  static final veryLargeWCN = normal(22, AppColor.textSecondary);
  static final largeWCN = normal(16, AppColor.textSecondary);
  static final mediumWCN = normal(14, AppColor.textSecondary);
  static final smallWCN = normal(12, AppColor.textSecondary);

  // textSecondary Bold
  static final extraLargeBCB = bold(27, AppColor.textSecondary);
  static final veryLargeBCB = bold(22, AppColor.textSecondary);
  static final veryLarge20 = bold(20, AppColor.textSecondary);
  static final largeBCB = bold(16, AppColor.textSecondary);
  static final mediumBCB = bold(14, AppColor.textSecondary);
  static final smallBCB = bold(12, AppColor.textSecondary);

  // textSecondary Normal
  static final largeBCN = normal(16, AppColor.textSecondary);
  static final mediumBCN = normal(14, AppColor.textSecondary);
  static final smallBCN = normal(12, AppColor.textSecondary);


}



