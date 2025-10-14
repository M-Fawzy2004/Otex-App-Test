import 'package:flutter/material.dart';
import 'package:flutter_task/core/helper/spacing.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/location_row.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/monthly_installments_section.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/payment_option.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/price_section.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/property_condition.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/property_type_section.dart';
import 'package:flutter_task/feature/filter/presentation/view/widget/rom_count_section.dart';

class FilterSectionsList extends StatelessWidget {
  const FilterSectionsList({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = [
      const FilterDivider(),
      const LocationRow(),
      heightBox(20),
      const FilterDivider(),
      const MonthlyInstallmentsSection(),
      heightBox(20),
      const PropertyTypeSection(),
      heightBox(20),
      const RomCountSection(),
      heightBox(20),
      const PriceSection(),
      heightBox(20),
      const PaymentOption(),
      heightBox(20),
      const PropertyCondition(),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: sections.map((section) => section).toList(),
    );
  }
}

class FilterDivider extends StatelessWidget {
  const FilterDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(color: AppColors.darkGrey),
        heightBox(20),
      ],
    );
  }
}
