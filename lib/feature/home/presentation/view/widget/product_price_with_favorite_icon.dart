import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/core/utils/assets.dart';

class ProductPriceWithFavoriteIcon extends StatelessWidget {
  const ProductPriceWithFavoriteIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: RichText(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            text: TextSpan(
              style: AppStyles.font14BlackMeduim(context),
              children: [
                TextSpan(
                  text: '32,000,000جم/',
                  style: AppStyles.font14RedMeduim(context),
                ),
                TextSpan(
                  text: '60,000,000',
                  style: AppStyles.font12GreyMeduim(context).copyWith(
                    decoration: TextDecoration.lineThrough,
                    decorationThickness: 2.w,
                  ),
                ),
              ],
            ),
          ),
        ),
        Image.asset(
          Assets.imagesIconFavorite,
          width: 24.w,
          height: 24.h,
        ),
      ],
    );
  }
}
