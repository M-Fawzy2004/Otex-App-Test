import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/extension.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/core/utils/assets.dart';
import 'package:flutter_task/feature/filter/presentation/view/filter_view.dart';

class OffersSectionHeader extends StatelessWidget {
  const OffersSectionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Text(
            'أستكشف العروض',
            style: AppStyles.font16GreyMeduim(context),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              context.navigateWithSlideTransition(const FilterView());
            },
            child: Row(
              children: [
                Text(
                  'الكل',
                  style: AppStyles.font16GreyBold(context),
                ),
                widthBox(4),
                SizedBox(
                  height: 24.h,
                  width: 24.h,
                  child: Image.asset(Assets.imagesIconArrowBack),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
