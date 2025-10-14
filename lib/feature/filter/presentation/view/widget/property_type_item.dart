import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/app_radius.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/core/theme/app_styles.dart';

class PropertyTypeItem extends StatelessWidget {
  const PropertyTypeItem({
    super.key,
    this.onTap,
    required this.title,
    required this.isSelected,
  });

  final void Function()? onTap;
  final String title;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 40.h,
        padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 8.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.large),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : AppColors.lightGrey,
            width: 2.w,
          ),
        ),
        child: Text(
          title,
          style: isSelected
              ? AppStyles.font14PrimaryMeduim(context)
              : AppStyles.font14GreyMeduim(context),
        ),
      ),
    );
  }
}
