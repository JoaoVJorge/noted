import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:note/shared/entities/book_entity.dart';
import 'package:note/shared/enums/book_status.dart';
import 'package:note/theme/colors.dart';
import 'package:note/theme/text_styles.dart';
import 'package:svg_flutter/svg.dart';

class BookTile extends StatelessWidget {
  const BookTile({super.key, required this.book});

  final BookEntity book;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.neutral.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 80,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.colorfull.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SvgPicture.asset(
              'assets/icons/book.svg',
              width: 32,
              colorFilter: ColorFilter.mode(
                AppColors.colorfull.shade700,
                BlendMode.srcIn,
              ),
            ),
          ),
          Gap(8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(book.title, style: AppTextStyles.bold16),
              Text(book.author, style: AppTextStyles.translucent14),
              switch (book.category) {
                BookStatus.reading => Container(
                  margin: EdgeInsets.only(top: 4),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.colorfull.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Reading',
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.colorfull.shade700,
                    ),
                  ),
                ),
                BookStatus.completed => Container(
                  margin: EdgeInsets.only(top: 4),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.colorfull.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Completed',
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.colorfull.shade700,
                    ),
                  ),
                ),
                BookStatus.wantToRead => Container(
                  margin: EdgeInsets.only(top: 4),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.colorfull.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Want To Read',
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.colorfull.shade700,
                    ),
                  ),
                ),

                _ => SizedBox.shrink(),
              },
            ],
          ),
        ],
      ),
    );
  }
}
