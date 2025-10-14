import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/home_header_bar.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/product_price_with_favorite_icon.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/product_sold_count_row.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/product_title_with_offer_icon.dart';

class ProductDetailsSection extends StatelessWidget {
  const ProductDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
      child: Column(
        children: [
          const ProductTitleWithOfferIcon(),
          heightBox(8),
          const ProductPriceWithFavoriteIcon(),
          heightBox(8),
          const ProductSoldCountRow(),
          heightBox(27),
          const HomeHeaderBar(),
        ],
      ),
    );
  }
}
