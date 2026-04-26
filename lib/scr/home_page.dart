import 'package:flutter/material.dart';
import 'package:note/shared/widgets/clickable_circled_icon.dart';
import 'package:note/theme/colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.colorfull[50],
      body: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.colorfull[200],
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
          ),
        ),
        child: Column(
          spacing: 16,
          children: [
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
            Expanded(child: SizedBox()),
            ClickableCircledIcon(
              onTap: () {},
              isSelected: true,
              icon: 'assets/icons/setting.svg',
            ),
          ],
        ),
      ),
    );
  }
}
