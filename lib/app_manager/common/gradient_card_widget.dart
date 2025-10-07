import 'package:flutter/Material.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/utils/app_color.dart';

class GradientCardWidget extends StatelessWidget {
  final List<Color>? colors;
  final Widget child;
  const GradientCardWidget({super.key, this.colors, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        width: Get.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors ?? [AppColor.primaryLight, AppColor.primaryDark],
          ),
        ),
        child: child,
      ),
    );
  }
}
