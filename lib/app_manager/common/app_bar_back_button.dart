import 'package:flutter/Material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/value/dimension.dart';
import '../utils/app_color.dart';

class AppBarBackButton extends StatelessWidget {
  final Color ?backgroundColor;
  final Color ?iconColor;
  const AppBarBackButton({super.key , this.backgroundColor , this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: SizedBox(
          width: 24.w,
          height: 24.h,
          child: Container(
            decoration:   BoxDecoration(
              color: backgroundColor?? AppColor.primaryLight,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Padding(
                padding: AppPaddings.only(left: 6),
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 14.h,
                  color: iconColor?? AppColor.surfaceColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
