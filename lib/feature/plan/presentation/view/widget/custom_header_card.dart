import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/custom_ribbon_banner.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/selectable_price_row.dart';

class CustomHeaderCard extends StatelessWidget {
  final String nameHeaderCard;
  final String priceHeaderCard;
  final String? ribbonText;
  final bool showRibbon;
  final Color? ribbonBackgroundColor;
  final Color? ribbonTextColor;
  final Widget child;
  final bool isSelected;
  final VoidCallback? onTap;

  const CustomHeaderCard({
    super.key,
    required this.nameHeaderCard,
    required this.priceHeaderCard,
    this.ribbonText,
    this.showRibbon = false,
    this.ribbonBackgroundColor,
    this.ribbonTextColor,
    required this.child,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            margin: EdgeInsets.only(top: showRibbon ? 20.h : 0),
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: Colors.grey.shade300,
                width: isSelected ? 2.w : 1.w,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectablePriceRow(
                  isSelected: isSelected,
                  nameHeaderCard: nameHeaderCard,
                  priceHeaderCard: priceHeaderCard,
                ),
                heightBox(12),
                Divider(
                  color: AppColors.lightGrey,
                  indent: 16.w,
                  endIndent: 16.w,
                  thickness: 1,
                ),
                heightBox(12),
                child,
              ],
            ),
          ),
        ),
        if (showRibbon && ribbonText != null)
          Positioned(
            top: -7,
            right: 0,
            child: CustomRibbonBanner(
              text: ribbonText!,
              backgroundColor: ribbonBackgroundColor ?? const Color(0xFFFFC0CB),
              textColor: ribbonTextColor ?? const Color(0xFFE91E63),
            ),
          ),
      ],
    );
  }
}
