import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/app_radius.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/core/theme/app_styles.dart';

class CustomPackagesCard extends StatelessWidget {
  const CustomPackagesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 79.h,
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: AppColors.lightBackground,
        borderRadius: BorderRadius.circular(AppRadius.small),
        border: Border.all(
          color: AppColors.lightGrey,
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'باقات مخصصة لك',
            style: AppStyles.font14BlackMeduim(context),
          ),
          Text(
            'تواصل معنا لأختيار الباقة المناسبة لك',
            style: AppStyles.font12BlackNormal(context),
          ),
          Text(
            'فريق المبيعات',
            style: AppStyles.font16PrimaryBold(context),
          ),
        ],
      ),
    );
  }
}
