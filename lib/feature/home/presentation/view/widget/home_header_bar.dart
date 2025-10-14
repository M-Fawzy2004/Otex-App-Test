import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/utils/assets.dart';

class HomeHeaderBar extends StatelessWidget {
  const HomeHeaderBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(Assets.imagesIconCompanyIcon),
        const Spacer(),
        Image.asset(
          Assets.imagesIconCartIcon,
          height: 24.h,
          width: 32.w,
        ),
        widthBox(12),
        Image.asset(
          Assets.imagesIconLogoIcon,
          width: 15.w,
          height: 22.h,
        ),
      ],
    );
  }
}
