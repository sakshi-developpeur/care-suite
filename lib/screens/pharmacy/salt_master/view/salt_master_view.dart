import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/screens/pharmacy/salt_master/controller/salt_master_controller.dart';
import 'package:hms/screens/pharmacy/salt_master/view/widgets/salt_master_form.dart';
import 'package:hms/screens/pharmacy/salt_master/view/widgets/salt_master_list.dart';
import 'package:lottie/lottie.dart';

class SaltMasterView extends StatelessWidget {
  const SaltMasterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Obx(() {
        if (Get.find<SaltMasterController>().isLoading.value) {
          return _buildLoadingView();
        }
        return RefreshIndicator(
          onRefresh: Get.find<SaltMasterController>().refreshData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Form Section
                SaltMasterForm(),
                SizedBox(height: 24.h),
                // List Section
                SaltMasterList(),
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
        'Salt Master',
        style: MyTextTheme.largeBCB.copyWith(color: AppColor.surfaceColor),
      ),
      backgroundColor: AppColor.primaryColor,
      foregroundColor: AppColor.surfaceColor,
      elevation: 0,
      actions: [
        IconButton(
          onPressed: Get.find<SaltMasterController>().refreshData,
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
            'Loading Salt Master Data...',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
