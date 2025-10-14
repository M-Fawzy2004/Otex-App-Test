import 'package:flutter/material.dart';
import 'package:flutter_task/core/theme/app_styles.dart';
import 'package:flutter_task/core/utils/assets.dart';

class ProductTitleWithOfferIcon extends StatelessWidget {
  const ProductTitleWithOfferIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'جاكيت من الصوف مناسب',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.font14BlackMeduim(context),
          ),
        ),
        Image.asset(
          Assets.imagesIconBxsOffer,
        ),
      ],
    );
  }
}
