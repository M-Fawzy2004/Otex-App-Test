import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/app_radius.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/core/widget/custom_button.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/plan_view_body.dart';

class PlanView extends StatelessWidget {
  const PlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: const PlanViewBody(),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: CustomButton(
          text: 'التالى',
          borderRadius: AppRadius.large,
          backgroundColor: AppColors.primaryColor,
          textColor: AppColors.whiteColor,
          fontSize: 16.sp,
          fontWeight: FontWeight.w700,
          height: 44.h,
          onPressed: () {},
        ),
      ),
    );
  }
}
