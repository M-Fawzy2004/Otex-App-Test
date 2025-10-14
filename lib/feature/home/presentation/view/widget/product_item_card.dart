import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/app_radius.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/product_details_section.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/product_image.dart';

class ProductItemCard extends StatelessWidget {
  const ProductItemCard({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 360.h,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(AppRadius.small),
        border: Border.all(color: AppColors.lightGrey, width: 1.w),
      ),
      child: Column(
        children: [
          ProductImage(image: image),
          heightBox(8),
          const ProductDetailsSection(),
        ],
      ),
    );
  }
}
