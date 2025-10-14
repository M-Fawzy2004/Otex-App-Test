import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/app_radius.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/core/utils/assets.dart';

class FreeShippingBanner extends StatelessWidget {
  const FreeShippingBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32.h,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.lightRed,
        borderRadius: BorderRadius.circular(AppRadius.small),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          widthBox(8),
          Image.asset(
            Assets.imagesIconCheckIcon,
            width: 15.5.w,
            height: 11.5.h,
          ),
          widthBox(4),
          Text(
            'شحن مجانى',
            style: AppStyles.font12BlackNormal(context).copyWith(
              color: AppColors.green,
            ),
          ),
          const Spacer(),
          Text(
            'لأى عرض تطلبه دلوقتى !',
            style: AppStyles.font10GreyMeduim(context),
          ),
          widthBox(8),
        ],
      ),
    );
  }
}
