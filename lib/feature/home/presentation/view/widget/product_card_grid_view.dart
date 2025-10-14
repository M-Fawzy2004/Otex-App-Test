import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/utils/assets.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/product_item_card.dart';

class ProductCardGridView extends StatefulWidget {
  const ProductCardGridView({super.key});

  @override
  State<ProductCardGridView> createState() => _ProductCardGridViewState();
}

class _ProductCardGridViewState extends State<ProductCardGridView> {
  List<String> images = [
    Assets.imagesPngJacketBlac,
    Assets.imagesPngJacketBrown,
    Assets.imagesPngChooseBlack,
    Assets.imagesPngJacketBlac,
    Assets.imagesPngJacketBlac,
    Assets.imagesPngChooseBlack,
  ];

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) => ProductItemCard(
            image: images[index],
          ),
          childCount: images.length,
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 0.45,
        ),
      ),
    );
  }
}
