import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/utils/assets.dart';
import 'package:flutter_task/feature/home/data/model/product_model.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/category_item_card.dart';

class CatgoryCardListView extends StatelessWidget {
  const CatgoryCardListView({super.key});

  // products
  static const List<ProductModel> products = [
    ProductModel(
      name: 'موضة رجالى',
      image: Assets.imagesPngPersonImage,
    ),
    ProductModel(
      name: 'ساعات',
      image: Assets.imagesPngSmartWatch,
    ),
    ProductModel(
      name: 'موبايلات',
      image: Assets.imagesPngMobile,
    ),
    ProductModel(
      name: 'منتجات تجميل',
      image: Assets.imagesPngCosmetics,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        separatorBuilder: (context, index) => widthBox(12),
        itemCount: products.length,
        itemBuilder: (context, index) => CategoryItemCard(
          name: products[index].name,
          image: products[index].image,
        ),
      ),
    );
  }
}
