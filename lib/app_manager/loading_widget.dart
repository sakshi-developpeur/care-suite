import 'package:flutter/Material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import 'common/my_text_theme.dart';
import 'utils/constant.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 200.h),
        Lottie.asset(Constant.loading, height: 150, width: 150),

        Text('Loading... ', style: MyTextTheme.largeBCB),
      ],
    );
  }
}
