import 'package:flutter/Material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/utils/app_color.dart';

import 'common/app_bar_back_button.dart';
import 'common/my_text_theme.dart';

class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subTitle;
  final TextStyle? titleTextStyle;
  final List<Widget>? action;
  final bool? showLeading;
  final bool? centerTile;
  final Color? backgroundColor;
  const MyAppbar({
    super.key,
    required this.title,

    this.subTitle,
    this.titleTextStyle,
    this.backgroundColor,
    this.action,
    this.showLeading = true,
    this.centerTile = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 28.h,
      centerTitle: centerTile,
      backgroundColor: backgroundColor,
      automaticallyImplyLeading: false,
      title: subTitle != null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: MyTextTheme.veryLarge20.copyWith(
                    color: AppColor.surfaceColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(subTitle ?? '', style: MyTextTheme.smallBCB),
              ],
            )
          : Text(title),
      titleTextStyle: titleTextStyle,
      actions: action,
      leading: showLeading == true ? AppBarBackButton() : null,
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(double.infinity, 56);
}
