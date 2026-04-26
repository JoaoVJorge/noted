import 'package:flutter/material.dart';
import 'package:note/theme/colors.dart';
import 'package:note/theme/constants.dart';
import 'package:svg_flutter/svg.dart';

class CircledIcon extends StatelessWidget {
  final String icon;

  const CircledIcon({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Constants.circledIconSize,
      height: Constants.circledIconSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.neutral.shade50,
      ),
      child: SvgPicture.asset(
        icon,
        colorFilter: ColorFilter.mode(
          AppColors.neutral.shade900,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
