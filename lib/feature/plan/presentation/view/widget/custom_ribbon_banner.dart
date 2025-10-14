import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/app_radius.dart';
import 'package:flutter_task/core/helper/ribbon_clipper.dart';
import 'package:flutter_task/core/theme/app_styles.dart';

class CustomRibbonBanner extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final double? height;

  const CustomRibbonBanner({
    super.key,
    required this.text,
    this.backgroundColor = const Color(0xFFFFC0CB),
    this.textColor = const Color(0xFFE91E63),
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: RibbonClipper(),
      child: Container(
        height: height ?? 40.h,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppRadius.small),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Center(
          child: Text(
            text,
            style: AppStyles.font12BlackMeduim(context).copyWith(
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
