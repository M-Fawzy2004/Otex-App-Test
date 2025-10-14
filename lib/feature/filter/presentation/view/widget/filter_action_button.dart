import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/app_radius.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/core/widget/custom_button.dart';

class FilterActionButton extends StatelessWidget {
  const FilterActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: CustomButton(
        text: 'شاهد 10,000+ نتائج',
        borderRadius: AppRadius.large,
        backgroundColor: AppColors.primaryColor,
        textColor: AppColors.whiteColor,
        fontSize: 16.sp,
        fontWeight: FontWeight.w700,
        height: 44.h,
        onPressed: () {},
      ),
    );
  }
}
