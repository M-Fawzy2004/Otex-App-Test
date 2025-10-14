import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/category_tabs.dart';

class CategoryListView extends StatefulWidget {
  const CategoryListView({super.key});

  @override
  State<CategoryListView> createState() => _CategoryListViewState();
}

class _CategoryListViewState extends State<CategoryListView> {
  int selectedIndex = 0;

  final List<String> categories = [
    'كل العروض',
    'ملابس',
    'إكسسوارات',
    'الكترونيات',
  ];

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 41.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          separatorBuilder: (context, index) => widthBox(8),
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.only(right: 16.w),
          itemBuilder: (context, index) {
            return CategoryTabs(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              text: categories[index],
              isSelected: selectedIndex == index,
            );
          },
        ),
      ),
    );
  }
}
