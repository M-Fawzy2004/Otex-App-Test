import 'package:flutter/material.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/category_section.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/filter_action_button.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/filter_sections_list.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/filter_top_bar.dart';

class FilterViewBody extends StatelessWidget {
  const FilterViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          heightBox(12),
          const FilterTopBar(),
          heightBox(32),
          const CategorySection(),
          heightBox(28),
          const FilterSectionsList(),
          heightBox(78),
          const FilterActionButton(),
          heightBox(16),
        ],
      ),
    );
  }
}
