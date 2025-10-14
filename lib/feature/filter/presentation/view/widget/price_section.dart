import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/custom_text_field.dart';

class PriceSection extends StatelessWidget {
  const PriceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            'الأقساط الشهرية',
            style: AppStyles.font16GreyMeduim(context),
          ),
        ),
        heightBox(12),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: [
              const Expanded(
                child: CustomTextField(
                  hintText: 'أقل سعر',
                ),
              ),
              widthBox(12),
              const Expanded(
                child: CustomTextField(
                  hintText: 'اعلى سعر',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
