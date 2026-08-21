import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import 'package:hms/data_model/room_master_model.dart';
import '../controller/room_master_controller.dart';

class RoomMasterView extends BasePage<RoomMasterController> {
  const RoomMasterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      appBar: _buildAppBar(),
      body: Obx(() => controller.isLoading
          ? _buildLoadingView()
          : _buildMainContent()),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Row(
        children: [
          Icon(
            Icons.room,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
          Spacing.w(8),
          Text(
            'Room Master',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.surfaceColor),
          ),
        ],
      ),
      backgroundColor: AppColor.primaryColor,
      foregroundColor: AppColor.surfaceColor,
      elevation: 0,
      actions: [
        IconButton(
          onPressed: controller.refreshData,
          icon: Icon(
            Icons.refresh,
            color: AppColor.surfaceColor,
            size: 24.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingView() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildMainContent() {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return _buildMobileLayout(controller);
        } else {
          return _buildDesktopLayout(controller);
        }
      },
    );
  }

  Widget _buildMobileLayout(RoomMasterController controller) {
    return SingleChildScrollView(
      padding: AppPaddings.all(16.w),
      child: Column(
        children: [
          _buildForm(controller),
          Spacing.h(24.h),
          _buildMobileList(controller),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(RoomMasterController controller) {
    return Padding(
      padding: AppPaddings.all(24.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Form Section
          Expanded(
            flex: 1,
            child: _buildForm(controller),
          ),
          Spacing.w(24.w),
          // List Section
          Expanded(
            flex: 2,
            child: _buildDesktopList(controller),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(RoomMasterController controller) {
    return Container(
      padding: AppPaddings.all(20.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFormHeader(controller),
            Spacing.h(20.h),
            _buildFormFields(controller),
            Spacing.h(24.h),
            _buildActionButtons(controller),
          ],
        ),
      ),
    );
  }

  Widget _buildFormHeader(RoomMasterController controller) {
    return Row(
      children: [
        Icon(
          Icons.room,
          color: AppColor.primaryColor,
          size: 24.sp,
        ),
        Spacing.w(12.w),
        Text(
          'Room Master',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
      ],
    );
  }

  Widget _buildFormFields(RoomMasterController controller) {
    return Column(
      children: [
        // Room Type Dropdown
        Obx(() => DropdownButtonFormField<String>(
          value: controller.selectedRoomType.value.isEmpty ? null : controller.selectedRoomType.value,
          decoration: InputDecoration(
            labelText: 'Room Type',
            hintText: 'Select Room Type',
            prefixIcon: Icon(Icons.meeting_room, color: AppColor.primaryLight, size: 20),
            border: OutlineInputBorder(
              borderRadius: AppRadius.all(8.r),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.all(8.r),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadius.all(8.r),
              borderSide: BorderSide(color: AppColor.primaryColor, width: 2),
            ),
          ),
          items: controller.roomTypeList.map((roomType) {
            return DropdownMenuItem<String>(
              value: roomType.roomTypeName,
              child: Text(roomType.roomTypeName ?? ''),
            );
          }).toList(),
          onChanged: (value) {
            controller.selectedRoomType.value = value ?? '';
          },
          validator: controller.validateRoomType,
        )),
        Spacing.h(16.h),
        // Bed Number
        MyTextField(
          controller: controller.bedNoController,
          labelText: 'Bed No.',
          hintText: 'Enter bed number',
          prefixIcon: Icon(Icons.bed, color: AppColor.primaryLight, size: 20),
          validator: controller.validateBedNo,
        ),
        Spacing.h(16.h),
        // Charges
        MyTextField(
          controller: controller.chargesController,
          labelText: 'Charges',
          hintText: 'Enter charges',
          prefixIcon: Icon(Icons.currency_rupee, color: AppColor.primaryLight, size: 20),
          keyboardType: TextInputType.number,
          validator: controller.validateCharges,
        ),
      ],
    );
  }

  Widget _buildActionButtons(RoomMasterController controller) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;
        
        if (isMobile) {
          return Obx(() => Column(
            children: [
              if (controller.isEditMode.value) ...[
                SizedBox(
                  width: double.infinity,
                  child: MyButton(
                    title: 'Cancel',
                    onPress: controller.cancelEdit,
                    color: AppColor.textTertiary,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(Icons.cancel, color: AppColor.surfaceColor, size: 16),
                  ),
                ),
                Spacing.h(12.h),
              ] else ...[
                SizedBox(
                  width: double.infinity,
                  child: MyButton(
                    title: 'Refresh',
                    onPress: controller.refreshData,
                    color: AppColor.textTertiary,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(Icons.refresh, color: AppColor.surfaceColor, size: 16),
                  ),
                ),
                Spacing.h(12.h),
              ],
              SizedBox(
                width: double.infinity,
                child: MyButton(
                  title: controller.isEditMode.value ? 'Update' : 'Save',
                  onPress: controller.saveRoomMaster,
                  color: AppColor.successColor,
                  textColor: AppColor.surfaceColor,
                  suffixIcon: Icon(
                    controller.isEditMode.value ? Icons.update : Icons.save, 
                    color: AppColor.surfaceColor, 
                    size: 16
                  ),
                ),
              ),
            ],
          ));
        } else {
          return Obx(() => Row(
            children: [
              if (controller.isEditMode.value) ...[
                Expanded(
                  child: MyButton(
                    title: 'Cancel',
                    onPress: controller.cancelEdit,
                    color: AppColor.textTertiary,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(Icons.cancel, color: AppColor.surfaceColor, size: 16),
                  ),
                ),
                Spacing.w(16.w),
              ] else ...[
                Expanded(
                  child: MyButton(
                    title: 'Refresh',
                    onPress: controller.refreshData,
                    color: AppColor.textTertiary,
                    textColor: AppColor.surfaceColor,
                    suffixIcon: Icon(Icons.refresh, color: AppColor.surfaceColor, size: 16),
                  ),
                ),
                Spacing.w(16.w),
              ],
              Expanded(
                child: MyButton(
                  title: controller.isEditMode.value ? 'Update' : 'Save',
                  onPress: controller.saveRoomMaster,
                  color: AppColor.successColor,
                  textColor: AppColor.surfaceColor,
                  suffixIcon: Icon(
                    controller.isEditMode.value ? Icons.update : Icons.save, 
                    color: AppColor.surfaceColor, 
                    size: 16
                  ),
                ),
              ),
            ],
          ));
        }
      },
    );
  }

  Widget _buildMobileList(RoomMasterController controller) {
    return Column(
      children: [
        _buildListHeader(controller),
        Spacing.h(16.h),
        _buildMobileRoomList(controller),
      ],
    );
  }

  Widget _buildDesktopList(RoomMasterController controller) {
    return Column(
      children: [
        _buildListHeader(controller),
        Spacing.h(16.h),
        _buildDesktopRoomList(controller),
      ],
    );
  }

  Widget _buildListHeader(RoomMasterController controller) {
    return Container(
      padding: AppPaddings.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.1),
        borderRadius: AppRadius.all(8.r),
        border: Border.all(color: AppColor.primaryColor.withOpacity(0.2)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 600;
          
          if (isMobile) {
            return Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.list_alt,
                      color: AppColor.primaryColor,
                      size: 20.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Room List',
                      style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                    ),
                  ],
                ),
                Spacing.h(12.h),
                MyTextField(
                  controller: controller.searchController,
                  hintText: 'Search by Room Type...',
                  prefixIcon: Icon(Icons.search, color: AppColor.textTertiary, size: 16),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.clear, color: AppColor.textTertiary, size: 16),
                    onPressed: controller.clearSearch,
                  ),
                ),
              ],
            );
          } else {
            return Row(
              children: [
                Icon(
                  Icons.list_alt,
                  color: AppColor.primaryColor,
                  size: 20.sp,
                ),
                Spacing.w(8.w),
                Text(
                  'Room List',
                  style: MyTextTheme.mediumBCB.copyWith(color: AppColor.primaryColor),
                ),
                const Spacer(),
                // Search field with flexible width
                Flexible(
                  child: SizedBox(
                    width: 300.w,
                    child: MyTextField(
                      controller: controller.searchController,
                      hintText: 'Search by Room Type...',
                      prefixIcon: Icon(Icons.search, color: AppColor.textTertiary, size: 16),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.clear, color: AppColor.textTertiary, size: 16),
                        onPressed: controller.clearSearch,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildMobileRoomList(RoomMasterController controller) {
    return Obx(() => controller.filteredRoomMasterList.isEmpty
        ? _buildEmptyState()
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.filteredRoomMasterList.length,
            itemBuilder: (context, index) {
              final room = controller.filteredRoomMasterList[index];
              return _buildMobileRoomCard(room, controller);
            },
          ));
  }

  Widget _buildDesktopRoomList(RoomMasterController controller) {
    return Obx(() => controller.filteredRoomMasterList.isEmpty
        ? _buildEmptyState()
        : _buildRoomTable(controller));
  }

  Widget _buildMobileRoomCard(RoomMasterData room, RoomMasterController controller) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        border: Border.all(color: AppColor.borderColor.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.08),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppRadius.all(12.r),
          onTap: () => controller.editRoom(room),
          child: Padding(
            padding: AppPaddings.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: AppPaddings.all(8.w),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor.withOpacity(0.1),
                        borderRadius: AppRadius.all(8.r),
                      ),
                      child: Icon(
                        Icons.room,
                        color: AppColor.primaryColor,
                        size: 20.sp,
                      ),
                    ),
                    Spacing.w(12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            room.roomTypeName ?? '',
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Spacing.h(4.h),
                          Text(
                            'Room Type',
                            style: MyTextTheme.smallBCN.copyWith(
                              color: AppColor.textTertiary,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: AppPaddings.all(6.w),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor.withOpacity(0.1),
                        borderRadius: AppRadius.all(6.r),
                      ),
                      child: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 16.sp,
                      ),
                    ),
                  ],
                ),
                Spacing.h(12.h),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: AppPaddings.all(12.w),
                        decoration: BoxDecoration(
                          color: AppColor.scaffoldBackground,
                          borderRadius: AppRadius.all(8.r),
                          border: Border.all(color: AppColor.borderColor.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bed No.',
                              style: MyTextTheme.smallBCN.copyWith(
                                color: AppColor.textTertiary,
                                fontSize: 11.sp,
                              ),
                            ),
                            Spacing.h(4.h),
                            Text(
                              room.roomBedNo ?? '',
                              style: MyTextTheme.mediumBCB.copyWith(
                                color: AppColor.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Spacing.w(12.w),
                    Expanded(
                      child: Container(
                        padding: AppPaddings.all(12.w),
                        decoration: BoxDecoration(
                          color: AppColor.scaffoldBackground,
                          borderRadius: AppRadius.all(8.r),
                          border: Border.all(color: AppColor.borderColor.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Charges',
                              style: MyTextTheme.smallBCN.copyWith(
                                color: AppColor.textTertiary,
                                fontSize: 11.sp,
                              ),
                            ),
                            Spacing.h(4.h),
                            Text(
                              '₹${room.roomBedCharge?.toString() ?? '0'}',
                              style: MyTextTheme.mediumBCB.copyWith(
                                color: AppColor.successColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoomTable(RoomMasterController controller) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12.r),
        border: Border.all(color: AppColor.borderColor.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.05),
            blurRadius: 8.r,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: MaterialStateProperty.all(AppColor.primaryColor.withOpacity(0.05)),
          headingRowHeight: 56.h,
          dataRowHeight: 64.h,
          horizontalMargin: 16.w,
          columnSpacing: 24.w,
          columns: [
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.edit,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Action',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.meeting_room,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Room Type',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.bed,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Bed No.',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            DataColumn(
              label: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.currency_rupee,
                      color: AppColor.primaryColor,
                      size: 16.sp,
                    ),
                    Spacing.w(8.w),
                    Text(
                      'Charges',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          rows: controller.filteredRoomMasterList.map((room) {
            return DataRow(
              cells: [
                DataCell(
                  Container(
                    padding: AppPaddings.all(8.w),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor.withOpacity(0.1),
                      borderRadius: AppRadius.all(8.r),
                    ),
                    child: IconButton(
                      onPressed: () => controller.editRoom(room),
                      icon: Icon(
                        Icons.edit,
                        color: AppColor.primaryColor,
                        size: 18.sp,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          room.roomTypeName ?? '',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacing.h(4.h),
                        Text(
                          'Room Type',
                          style: MyTextTheme.smallBCN.copyWith(
                            color: AppColor.textTertiary,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          room.roomBedNo ?? '',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacing.h(4.h),
                        Text(
                          'Bed Number',
                          style: MyTextTheme.smallBCN.copyWith(
                            color: AppColor.textTertiary,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                DataCell(
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '₹${room.roomBedCharge?.toString() ?? '0'}',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.successColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacing.h(4.h),
                        Text(
                          'Charges',
                          style: MyTextTheme.smallBCN.copyWith(
                            color: AppColor.textTertiary,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppPaddings.all(40.w),
      child: Column(
        children: [
          Container(
            padding: AppPaddings.all(24.w),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(50.r),
            ),
            child: Icon(
              Icons.room_outlined,
              size: 48.sp,
              color: AppColor.primaryColor,
            ),
          ),
          Spacing.h(24.h),
          Text(
            'No Rooms Found',
            style: MyTextTheme.largeBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Spacing.h(8.h),
          Text(
            'Add your first room to get started',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          Spacing.h(24.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: AppRadius.all(20.r),
              border: Border.all(color: AppColor.primaryColor.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.add,
                  color: AppColor.primaryColor,
                  size: 16.sp,
                ),
                Spacing.w(8.w),
                Text(
                  'Start by adding a room above',
                  style: MyTextTheme.smallBCB.copyWith(
                    color: AppColor.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
