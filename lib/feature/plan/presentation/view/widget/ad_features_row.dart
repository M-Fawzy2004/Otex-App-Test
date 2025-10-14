import 'package:flutter/material.dart';
import 'package:flutter_task/core/utils/assets.dart';
import 'package:flutter_task/feature/plan/presentation/view/widget/ad_features_column.dart';

class AdFeaturesRow extends StatelessWidget {
  const AdFeaturesRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AdFeaturesColumn(),
        const Spacer(),
        Image.asset(Assets.imagesPngNumberOfViewSeven),
      ],
    );
  }
}
