import 'package:flutter/material.dart';
import 'package:flutter_task/core/theme/app_colors.dart';
import 'package:flutter_task/core/utils/assets.dart';
import 'package:flutter_task/feature/main_home/presentation/view/widget/bottom_nav_item.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              BottomNavItem(
                icon: Assets.imagesIconHomeIcon,
                label: 'الرئيسية',
                isActive: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              BottomNavItem(
                icon: Assets.imagesIconChatIcon,
                label: 'محادثة',
                isActive: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              BottomNavItem(
                icon: Assets.imagesIconAddBoxIcon,
                label: 'أضف أعلان',
                isActive: currentIndex == 2,
                isAddButton: true,
                onTap: () => onTap(2),
              ),
              BottomNavItem(
                icon: Assets.imagesIconDatasetIcon,
                label: 'أعلاناتى',
                isActive: currentIndex == 3,
                onTap: () => onTap(3),
              ),
              BottomNavItem(
                icon: Assets.imagesIconProfileIcon,
                label: 'حسابى',
                isActive: currentIndex == 4,
                onTap: () => onTap(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
