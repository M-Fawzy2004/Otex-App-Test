import 'package:flutter/material.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/utils/assets.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/ad_details_row.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/ad_features_row.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/custom_packages_card.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/icon_with_optional_text.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/custom_header_card.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/plan_header.dart';

class PlanViewBody extends StatelessWidget {
  const PlanViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          heightBox(16),
          const PlanHeader(),
          heightBox(20),
          CustomHeaderCard(
            ribbonText: 'جديد',
            nameHeaderCard: 'أساسية',
            priceHeaderCard: '3,000ج.م',
            isSelected: false,
            onTap: () {},
            child: const IconWithOptionalText(
              text: 'صلاحية الأعلان 30 يوم',
              imagePath: Assets.imagesIconTimerClock,
            ),
          ),
          heightBox(24),
          CustomHeaderCard(
            showRibbon: true,
            ribbonText: 'جديد',
            nameHeaderCard: 'أكسترا',
            priceHeaderCard: '3,000ج.م',
            isSelected: true,
            onTap: () {},
            child: const AdFeaturesRow(),
          ),
          heightBox(24),
          CustomHeaderCard(
            showRibbon: true,
            ribbonText: 'أفضل قيمة مقابل سعر',
            nameHeaderCard: 'بلس',
            priceHeaderCard: '3,000ج.م',
            isSelected: true,
            onTap: () {},
            child: const AdDetailsRow(
              imageNumber: Assets.imagesPngNumberOfView18,
            ),
          ),
          heightBox(24),
          CustomHeaderCard(
            ribbonText: 'أعلى مشاهدات',
            showRibbon: true,
            nameHeaderCard: 'سوبر',
            priceHeaderCard: '3,000ج.م',
            isSelected: false,
            onTap: () {},
            child: const AdDetailsRow(
              imageNumber: Assets.imagesPngNumberOfView24,
            ),
          ),
          heightBox(32),
          const CustomPackagesCard(),
          heightBox(60),
        ],
      ),
    );
  }
}
