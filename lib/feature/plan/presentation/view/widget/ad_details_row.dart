import 'package:flutter/material.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/utils/assets.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/ad_features_column.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/icon_with_optional_text.dart';

class AdDetailsRow extends StatelessWidget {
  const AdDetailsRow({super.key, required this.imageNumber});

  final String imageNumber;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AdFeaturesColumn(),
            heightBox(8),
            const IconWithOptionalText(
              text: 'ظهور فى كل محافظات مصر',
              imagePath: Assets.imagesIconGlobe,
            ),
            heightBox(8),
            const IconWithOptionalText(
              text: 'أعلان مميز',
              imagePath: Assets.imagesIconWorkspacePremium,
            ),
            heightBox(8),
            const IconWithOptionalText(
              text: 'تثبيت فى مقاول صحى فى الجهراء',
              imagePath: Assets.imagesIconKeep,
            ),
            heightBox(8),
            const IconWithOptionalText(
              text: 'تثبيت فى مقاول صحى',
              hintText: '( خلال ال48 ساعة القادمة )',
              imagePath: Assets.imagesIconKeep,
            ),
          ],
        ),
        const Spacer(),
        Image.asset(imageNumber),
      ],
    );
  }
}
