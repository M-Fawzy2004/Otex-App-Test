import 'package:flutter/material.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/utils/assets.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/icon_with_optional_text.dart';

class AdFeaturesColumn extends StatelessWidget {
  const AdFeaturesColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const IconWithOptionalText(
          text: 'صلاحية الأعلان 30 يوم',
          imagePath: Assets.imagesIconTimerClock,
        ),
        heightBox(8),
        const IconWithOptionalText(
          text: 'رفع لأعلى القائمة كل 3 أيام',
          imagePath: Assets.imagesIconRocket,
        ),
        heightBox(8),
        const IconWithOptionalText(
          text: 'تثبيت فى مقاول صحى',
          hintText: '( خلال ال48 ساعة القادمة )',
          imagePath: Assets.imagesIconKeep,
        ),
      ],
    );
  }
}
