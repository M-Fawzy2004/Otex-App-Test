import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/app_radius.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/core/theme/app_styles.dart';

class SelectablePriceRow extends StatelessWidget {
  const SelectablePriceRow({
    super.key,
    required this.isSelected,
    required this.nameHeaderCard,
    required this.priceHeaderCard,
  });

  final bool isSelected;
  final String nameHeaderCard;
  final String priceHeaderCard;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: 24.w,
              height: 24.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.r),
                color: isSelected ? AppColors.lightBlue : Colors.transparent,
                border: Border.all(
                  color: isSelected ? AppColors.lightBlue : Colors.black,
                  width: 3.w,
                ),
              ),
              child: isSelected
                  ? Icon(
                      Icons.check_sharp,
                      size: 16.sp,
                      color: Colors.white,
                    )
                  : null,
            ),
            widthBox(4),
            Text(
              nameHeaderCard,
              style: AppStyles.font16PrimaryBold(context).copyWith(
                color: isSelected ? AppColors.lightBlue : Colors.black,
              ),
            ),
          ],
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Text(
              priceHeaderCard,
              style: AppStyles.font16PrimaryBold(context).copyWith(
                color: AppColors.orange,
              ),
            ),
            Positioned(
              bottom: 3.h,
              left: -2.w,
              right: -2.w,
              child: Container(
                height: 2.h,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(AppRadius.small),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
