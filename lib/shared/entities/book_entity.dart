import 'package:equatable/equatable.dart';
import 'package:note/shared/enums/book_status.dart';

class BookEntity extends Equatable {
  final String title;
  final String author;
  final BookStatus category;
  final double rating;

  const BookEntity({
    required this.title,
    required this.author,
    this.category = BookStatus.none,
    this.rating = 0,
    t,
  });

  @override
  List<Object> get props => [title, author, category, rating];
}
