import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/core/utils/assets.dart';

class ProductSoldCountRow extends StatelessWidget {
  const ProductSoldCountRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          Assets.imagesIconLocalFire,
          width: 12.w,
          height: 12.h,
        ),
        widthBox(5),
        Text(
          'تم بيع 3.3k+',
          style: AppStyles.font10GreyMeduim(context),
        ),
      ],
    );
  }
}
