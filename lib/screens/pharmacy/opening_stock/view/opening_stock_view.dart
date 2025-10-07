import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/screens/pharmacy/opening_stock/controller/opening_stock_controller.dart';
import 'package:hms/screens/pharmacy/opening_stock/view/widgets/opening_stock_form.dart';
import 'package:hms/screens/pharmacy/opening_stock/view/widgets/opening_stock_list.dart';
import 'package:lottie/lottie.dart';

class OpeningStockView extends StatelessWidget {
  const OpeningStockView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Obx(() {
        if (Get.find<OpeningStockController>().isLoading.value) {
          return _buildLoadingView();
        }
        return RefreshIndicator(
          onRefresh: Get.find<OpeningStockController>().refreshData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Form Section
                OpeningStockForm(),
                SizedBox(height: 24.h),
                // List Section
                OpeningStockList(),
              ],
            ),
          ),
        );
      }),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text(
        'Opening Stock',
        style: MyTextTheme.largeBCB.copyWith(color: AppColor.surfaceColor),
      ),
      backgroundColor: AppColor.primaryColor,
      foregroundColor: AppColor.surfaceColor,
      elevation: 0,
      actions: [
        IconButton(
          onPressed: Get.find<OpeningStockController>().refreshData,
          icon: const Icon(Icons.refresh),
        ),
      ],
    );
  }

  Widget _buildLoadingView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/Heartbeat Lottie Animation.json',
            width: 200.w,
            height: 200.h,
          ),
          SizedBox(height: 24.h),
          Text(
            'Loading Opening Stock Data...',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
