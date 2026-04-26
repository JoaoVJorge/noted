import 'package:flutter/material.dart';
import 'package:note/theme/colors.dart';
import 'package:note/theme/text_styles.dart';
import 'package:svg_flutter/svg_flutter.dart';

class CountCard extends StatelessWidget {
  final String icon;
  final String name;
  final int count;

  const CountCard({
    super.key,
    required this.icon,
    required this.name,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.neutral.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 8,
            children: [
              Center(
                child: SvgPicture.asset(
                  icon,
                  width: 20,
                  height: 20,
                  colorFilter: ColorFilter.mode(
                    AppColors.colorfull.shade800,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              Text(name, style: AppTextStyles.translucent16),
            ],
          ),
          Text('$count', style: AppTextStyles.bold20),
        ],
      ),
    );
  }
}
