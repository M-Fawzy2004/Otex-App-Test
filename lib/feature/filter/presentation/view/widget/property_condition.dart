import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/property_type_item.dart';

class PropertyCondition extends StatefulWidget {
  const PropertyCondition({super.key});

  @override
  State<PropertyCondition> createState() => _PropertyConditionState();
}

class _PropertyConditionState extends State<PropertyCondition> {
  int selectedIndex = 0;
  List<String> propertyTypes = [
    'أى',
    'جاهز',
    'قيد الأنشاء',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'طريقة الدفع',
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
