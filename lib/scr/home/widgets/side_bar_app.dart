import 'package:flutter/material.dart';
import 'package:note/shared/widgets/clickable_circled_icon.dart';
import 'package:note/theme/colors.dart';

class SideBarApp extends StatelessWidget {
  const SideBarApp({super.key});

  final double borderRadius = 16;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.colorfull.shade200,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(borderRadius),
          bottomRight: Radius.circular(borderRadius),
          bottomLeft: Radius.circular(borderRadius),
        ),
      ),
      child: Column(
        spacing: 16,
        children: [
          Image.asset('assets/images/logo.png', width: 40),
          ClickableCircledIcon(
            onTap: () {},
            isSelected: false,
            icon: 'assets/icons/book.svg',
          ),
          ClickableCircledIcon(
            onTap: () {},
            isSelected: true,
            icon: 'assets/icons/notebook.svg',
          ),
          Spacer(),
          ClickableCircledIcon(
            onTap: () {},
            isSelected: true,
            icon: 'assets/icons/setting.svg',
          ),
        ],
      ),
    );
  }
}
