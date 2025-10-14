import 'package:flutter/material.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/category_list_view.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/free_shipping_banner.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/offers_section_header.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/category_card_list_view.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/product_card_grid_view.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // height box
        SliverToBoxAdapter(
          child: heightBox(45),
        ),

        // home header
        const SliverToBoxAdapter(
          child: OffersSectionHeader(),
        ),

        // height box
        SliverToBoxAdapter(
          child: heightBox(12),
        ),

        // catgory tab list header
        const CategoryListView(),

        // height box
        SliverToBoxAdapter(
          child: heightBox(33),
        ),

        // catgory list
        const SliverToBoxAdapter(
          child: CatgoryCardListView(),
        ),

        // height box
        SliverToBoxAdapter(
          child: heightBox(33),
        ),

        // free shipping
        const SliverToBoxAdapter(
          child: FreeShippingBanner(),
        ),

        // height box
        SliverToBoxAdapter(
          child: heightBox(20),
        ),

        // product grid
        const ProductCardGridView(),

        // height box
        SliverToBoxAdapter(
          child: heightBox(28),
        ),
      ],
    );
  }
}
