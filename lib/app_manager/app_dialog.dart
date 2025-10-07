
import 'package:flutter/Material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../core/value/dimension.dart';
import 'utils/app_color.dart';
import 'common/my_text_theme.dart';
import 'utils/constant.dart';

class AppDialog{

  static void appDialog(context , {
    String ? title,
    String ?subtitle,
   required String confirmButtonText,
  required void Function() onPress,
    Widget ? content,



  }) {
    showDialog(context: context, builder: (context){
      return AlertDialog(
        backgroundColor: Colors.white,
        insetPadding: AppPaddings.all(12),

        title: subtitle!=null?Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Text(title.toString(),
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold)),
            Text(subtitle.toString(),
                style: Theme.of(context).textTheme.bodyLarge),
          ],
        ): Text(title.toString(),
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
              style: TextButton.styleFrom(
                side: BorderSide(color: Colors.black),
              ),
              onPressed: () {
                Get.back();
              },
              child: Text(
                'Cancel',
                style: MyTextTheme.mediumBCN,
              )),
          TextButton(
              style: TextButton.styleFrom(
                  backgroundColor:AppColor.primaryLight
              ),
              onPressed: () {
               onPress();
              },
              child: Text(
                 confirmButtonText,
                style: MyTextTheme.mediumWCB.copyWith(
                  color: Colors.white
                ),
              )),
        ],
        content: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: content ?? Container()),
      );
    });








  }





  static void deleteDialog(
      context, {
        final String? buttonText,
        final String? title,
        final String? subTitle,
        final String? imagePath,
        final TextStyle ?titleStyle,
        required final VoidCallback onPress,
        final bool ? showButtonInRow =false,
      }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: SvgPicture.asset(Constant.closeIcon))),
          iconColor: Colors.black,
          insetPadding: EdgeInsets.all(5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 15,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SvgPicture.asset(
                      height: 150.h,
                      imagePath??Constant.deleteImage
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),

                Text(
                  title?? 'Are you sure want to delete ?',
                  style:titleStyle?? MyTextTheme.veryLargeBCB,
                ),
                SizedBox(
                  height: 5.h,
                ),
                Text(
                  subTitle?? '',
                  style:titleStyle?? MyTextTheme.mediumBCB,
                ),
                if(showButtonInRow == false) ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryLight,
                    fixedSize: Size(MediaQuery
                        .sizeOf(context)
                        .width, 40.h),
                  ),
                  onPressed: () {
                    onPress();
                  },
                  child: Text(buttonText ?? 'Delete',
                      style: TextStyle(color: Colors.white)),
                ),

                if(showButtonInRow == false) ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      fixedSize: Size(MediaQuery
                          .sizeOf(context)
                          .width, 40.h),
                      backgroundColor: AppColor.primaryLight.withValues(alpha: 0.3)
                  ),
                  onPressed: () {
                    Navigator.pop(
                      context,
                    );
                  },
                  child: const Text('Cancel'),
                ),

                if(showButtonInRow == true) Row(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:  AppColor.primaryLight,
                          fixedSize: Size(MediaQuery
                              .sizeOf(context)
                              .width, 40.h),
                        ),
                        onPressed: () {
                          onPress();
                        },
                        child: Text(buttonText ?? 'Delete',
                            style:MyTextTheme.mediumBCB.copyWith(
                              color: Colors.white
                            )),
                      ),
                    ),

                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            fixedSize: Size(MediaQuery
                                .sizeOf(context)
                                .width, 40.h),
                            backgroundColor: AppColor.primaryLight.withValues(alpha: 0.3)),
                        onPressed: () {
                          Navigator.pop(
                            context,
                          );
                        },
                        child: const Text('Cancel'),
                      ),
                    ),
                  ],
                )


              ],
            ),
          ),
        );
      },
    );
  }




}