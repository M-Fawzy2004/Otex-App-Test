import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/core/theme/app_styles.dart';

class BottomNavItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool isActive;
  final bool isAddButton;
  final VoidCallback onTap;

  const BottomNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    this.isAddButton = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color iconColor = isAddButton
        ? AppColors.primaryColor
        : (isActive ? AppColors.blackColor : AppColors.greyColor);

    final Color borderColor = isAddButton
        ? (isActive ? AppColors.primaryColor : Colors.transparent)
        : (isActive ? AppColors.blackColor : Colors.transparent);

    final Color textColor = isAddButton
        ? (AppColors.primaryColor)
        : (isActive ? AppColors.blackColor : AppColors.greyColor);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Image.asset(
                    icon,
                    width: 24.sp,
                    height: 24.sp,
                    color: iconColor,
                  ),
                ),
                Text(
                  label,
                  style: AppStyles.font12GreyMeduim(context).copyWith(
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: isActive ? 6.h : 0,
            width: isActive ? 56.w : 0,
            decoration: BoxDecoration(
              border: isActive
                  ? Border(
                      bottom: BorderSide(
                        color: borderColor,
                        width: 2.w,
                      ),
                      left: BorderSide(
                        color: borderColor,
                        width: 2.w,
                      ),
                      right: BorderSide(
                        color: borderColor,
                        width: 2.w,
                      ),
                    )
                  : null,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(6.r),
                bottomRight: Radius.circular(6.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
