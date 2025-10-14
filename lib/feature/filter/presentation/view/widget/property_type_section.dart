import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/property_type_item.dart';

class PropertyTypeSection extends StatefulWidget {
  const PropertyTypeSection({super.key});

  @override
  State<PropertyTypeSection> createState() => _PropertyTypeSectionState();
}

class _PropertyTypeSectionState extends State<PropertyTypeSection> {
  int selectedIndex = 0;

  List<String> propertyTypes = [
    'الكل',
    'توين هاوس',
    'فيلا منفصلة',
    'تاون هاوس',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'النوع',
            style: AppStyles.font16GreyMeduim(context),
          ),
          heightBox(12),
          Wrap(
            direction: Axis.horizontal,
            spacing: 12.w,
            runSpacing: 12.h,
            children: List.generate(
              propertyTypes.length,
              (index) => PropertyTypeItem(
                onTap: () => setState(() => selectedIndex = index),
                title: propertyTypes[index],
                isSelected: selectedIndex == index,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
