import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/property_type_item.dart';

class RomCountSection extends StatefulWidget {
  const RomCountSection({super.key});

  @override
  State<RomCountSection> createState() => _RomCountSectionState();
}

class _RomCountSectionState extends State<RomCountSection> {
  List<String> propertyTypes = [
    '4 غرف',
    '5 غرف+',
    'الكل',
    'غرفتين',
    '3 غرف',
  ];
  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'عدد الغرف',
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
