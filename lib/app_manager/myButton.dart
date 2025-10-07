import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/utils/app_color.dart';

import '../core/value/dimension.dart';
import 'common/my_text_theme.dart';

class MyButton extends StatelessWidget {
  final String title;
  final double? height;
  final double? elevation;
  final double? borderWidth;
  final double? width;
  final Function? onPress;
  final Color? color;
  final TextStyle? textStyle;
  final Widget? suffixIcon;
  final Color? borderColor;
  final Color? textColor;

  const MyButton({
    super.key,
    required this.title,
    this.onPress,
    this.color,
    this.height,
    this.textStyle,
    this.elevation,
    this.suffixIcon,
    this.width,
    this.borderColor,
    this.borderWidth,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: borderColor != null
            ? Border.all(
                color: borderColor ?? Colors.red,
                width: borderWidth ?? 1,
              )
            : null,
        borderRadius: AppRadius.all(5),
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: Colors.black,
          shadowColor: AppColor.primaryLight,
          elevation: elevation ?? 0,
          backgroundColor: color ?? AppColor.primaryLight,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.all(5)),
        ),
        onPressed: () {
          onPress!();
        },
        child: Padding(
          padding: AppPaddings.all(6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    suffixIcon ?? Container(),
                    Visibility(
                      visible: suffixIcon != null,
                      child: const SizedBox(width: 5),
                    ),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style:
                          textStyle ??
                          MyTextTheme.mediumWCB.copyWith(
                            color: textColor ?? AppColor.surfaceColor,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MyElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Widget? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final Padding? padding;

  const MyElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 2,
        fixedSize: Size(Get.width, 50.h),
        backgroundColor: backgroundColor ?? AppColor.primaryLight,
        foregroundColor: AppColor.textTertiary,
        padding: AppPaddings.symmetric(h: 12, v: 12),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.all(6)),
        textStyle: MyTextTheme.mediumBCB.copyWith(
          fontFamily: 'Quicksand',
          color: textColor ?? AppColor.surfaceColor,
        ),
      ),
      child: icon == null
          ? Text(
              text,
              style: MyTextTheme.mediumBCB.copyWith(
                fontFamily: 'Quicksand',
                color: textColor ?? AppColor.surfaceColor,
              ),
            )
          : Row(
              spacing: 8,
              mainAxisSize: MainAxisSize.min,
              children: [
                icon ?? Container(),
                Text(
                  text,
                  style: MyTextTheme.mediumBCB.copyWith(
                    fontFamily: 'Quicksand',
                    color: textColor ?? AppColor.surfaceColor,
                  ),
                ),
              ],
            ),
    );
  }
}
