import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/font_weight_helper.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/core/utils/assets.dart';

class LocationRow extends StatelessWidget {
  const LocationRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Image.asset(Assets.imagesIconLocation),
          widthBox(8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الموقع',
                style: AppStyles.font14BlackMeduim(context),
              ),
              Text(
                'مصر',
                style: AppStyles.font12GreyMeduim(context).copyWith(
                  fontWeight: FontWeightHelper.normal,
                ),
              ),
            ],
          ),
          const Spacer(),
          Image.asset(Assets.imagesIconArrowBackOutline),
        ],
      ),
    );
  }
}
