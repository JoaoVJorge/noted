import 'package:flutter/material.dart';
import 'package:note/theme/colors.dart';
import 'package:note/theme/constants.dart';
import 'package:svg_flutter/svg.dart';

class ClickableCircledIcon extends StatelessWidget {
  final VoidCallback onTap;
  final bool isSelected;
  final String icon;

  const ClickableCircledIcon({
    super.key,
    required this.onTap,
    required this.isSelected,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Constants.circledIconSize,
        height: Constants.circledIconSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected
              ? AppColors.colorfull.shade900
              : AppColors.neutral.shade50,
        ),
        child: SvgPicture.asset(
          icon,
          colorFilter: ColorFilter.mode(
            isSelected
                ? AppColors.neutral.shade50
                : AppColors.colorfull.shade900,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
