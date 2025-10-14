import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/font_weight_helper.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/core/utils/assets.dart';

class SelectedCategoryHeader extends StatelessWidget {
  const SelectedCategoryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            Assets.imagesIconMaterialSymbols,
          ),
          widthBox(12),
          Column(
            children: [
              Text(
                'عقارات',
                style: AppStyles.font14BlackMeduim(context),
              ),
              Text(
                'فلل البيع',
                style: AppStyles.font12GreyMeduim(context).copyWith(
                  fontWeight: FontWeightHelper.normal,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            'تغيير',
            style: AppStyles.font14BlueBold(context),
          ),
        ],
      ),
    );
  }
}
