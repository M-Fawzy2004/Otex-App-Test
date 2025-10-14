import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/core/utils/assets.dart';

class FilterTopBar extends StatelessWidget {
  const FilterTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 30.h,
            width: 30.h,
            child: Image.asset(Assets.imagesIconCloseSmall),
          ),
          Text(
            'فلترة',
            style: AppStyles.font24BlackMeduim(context),
          ),
          const Spacer(),
          Text(
            'رجوع للأفتراضى',
            style: AppStyles.font16PrimaryBold(context),
          ),
        ],
      ),
    );
  }
}
