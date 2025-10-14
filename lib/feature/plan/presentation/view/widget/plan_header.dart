import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/font_weight_helper.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/core/utils/assets.dart';

class PlanHeader extends StatelessWidget {
  const PlanHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              Assets.imagesIconArrowRight,
              width: 24.w,
              height: 24.h,
            ),
            widthBox(8),
            Text(
              'أختر الباقات اللى تناسبك',
              style: AppStyles.font24BlackMeduim(context),
            ),
          ],
        ),
        heightBox(10),
        Text(
          'أختار من باقات التمييز بل أسفل اللى تناسب أحتياجاتك',
          style: AppStyles.font14GreyMeduim(context).copyWith(
            fontWeight: FontWeightHelper.normal,
          ),
        ),
      ],
    );
  }
}
