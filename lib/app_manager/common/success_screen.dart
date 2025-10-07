
import 'package:flutter/Material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/value/dimension.dart';
import '../utils/constant.dart';
import '../svg_assets.dart';
import 'my_text_theme.dart';

class SuccessScreen extends StatelessWidget {
  final String title;
  final String ?subTitle;
  const SuccessScreen({super.key, required this.title,   this.subTitle});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Customer Registered Successfully!' , style: MyTextTheme.largeBCB,),
          Spacing.h(10),
          Text('The new customer has been registered successfully in the system.' ,
            style: MyTextTheme.mediumBCB,),
          Spacing.h(40),
          Center(
            child: SvgAssets(
              path: Constant.successImage,
              height: 200.h,
              width: 200.h,
            ),
          ),
        ],
      ),
    );
  }
}
