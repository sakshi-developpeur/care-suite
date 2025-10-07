import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final Widget? icon;
  final bool isOutlined;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.padding,
    this.borderRadius,
    this.icon,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final defaultBackgroundColor = isOutlined
        ? Colors.transparent
        : Colors.blue;
    final defaultTextColor = isOutlined ? Colors.blue : Colors.white;
    final defaultBorderRadius = BorderRadius.circular(12.r);

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 52.h,
      child: isOutlined
          ? OutlinedButton(
              onPressed: isLoading ? null : onPressed,
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: backgroundColor ?? Colors.blue,
                  width: 2,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: borderRadius ?? defaultBorderRadius,
                ),
                padding:
                    padding ??
                    EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              ),
              child: _buildButtonContent(defaultTextColor),
            )
          : ElevatedButton(
              onPressed: isLoading ? null : onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor ?? defaultBackgroundColor,
                foregroundColor: textColor ?? defaultTextColor,
                shape: RoundedRectangleBorder(
                  borderRadius: borderRadius ?? defaultBorderRadius,
                ),
                padding:
                    padding ??
                    EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                elevation: 2,
              ),
              child: _buildButtonContent(defaultTextColor),
            ),
    );
  }

  Widget _buildButtonContent(Color defaultTextColor) {
    if (isLoading) {
      return SizedBox(
        height: 20.h,
        width: 20.w,
        child: const CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          icon!,
          SizedBox(width: 8.w),
          Text(
            text,
            style: TextStyle(
              color: textColor ?? defaultTextColor,
              fontSize: fontSize ?? 16.sp,
              fontWeight: fontWeight ?? FontWeight.w600,
            ),
          ),
        ],
      );
    }

    return Text(
      text,
      style: TextStyle(
        color: textColor ?? defaultTextColor,
        fontSize: fontSize ?? 16.sp,
        fontWeight: fontWeight ?? FontWeight.w600,
      ),
    );
  }
}
