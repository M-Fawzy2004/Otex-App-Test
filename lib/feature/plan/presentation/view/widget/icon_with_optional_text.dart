import 'package:flutter/material.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_styles.dart';

class IconWithOptionalText extends StatelessWidget {
  const IconWithOptionalText({
    super.key,
    required this.text,
    required this.imagePath,
    this.hintText,
  });

  final String imagePath;
  final String text;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(imagePath),
        widthBox(8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: AppStyles.font14BlackMeduim(context),
            ),
            if (hintText != null) ...[
              Text(
                hintText!,
                style: AppStyles.font14OrangeMeduim(context),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
