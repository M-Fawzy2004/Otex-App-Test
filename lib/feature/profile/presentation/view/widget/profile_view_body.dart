import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/app_radius.dart';
import 'package:flutter_task/core/helper/extension.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/feature/plan/presentation/view/plan_view.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            context.navigateWithSlideTransition(
              const PlanView(),
            );
          },
          child: Container(
            height: 50.h,
            width: double.infinity,
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.small),
              color: AppColors.lightGrey,
            ),
            child: Text(
              'أختر الباقة المناسبة لك',
              style: AppStyles.font16BlackBold(context),
            ),
          ),
        ),
      ],
    );
  }
}
