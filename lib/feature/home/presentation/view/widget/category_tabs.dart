import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/app_radius.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/core/theme/app_styles.dart';

class CategoryTabs extends StatelessWidget {
  const CategoryTabs({
    super.key,
    required this.text,
    this.onTap,
    required this.isSelected,
  });

  final String text;
  final void Function()? onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 41.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.lightOrange : AppColors.whiteColor,
          borderRadius: BorderRadius.circular(AppRadius.small),
          border: Border.all(
            color: isSelected ? AppColors.lightNavy : AppColors.lightGrey,
            width: 1.w,
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: isSelected
                ? AppStyles.font14OrangeMeduim(context)
                : AppStyles.font14GreyMeduim(context),
          ),
        ),
      ),
    );
  }
}
