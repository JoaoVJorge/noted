import 'package:note/shared/entities/book_entity.dart';
import 'package:note/shared/enums/book_status.dart';

class BookMock {
  final BookEntity bookMockOne = BookEntity(
    title: 'The Great Gatsby',
    author: 'Joao',
    category: BookStatus.reading,
    rating: 0,
  );

  final BookEntity bookMockTwo = BookEntity(
    title: 'To Kill a Mockingbird',
    author: 'Harper Lee',
    category: BookStatus.reading,
    rating: 0,
  );
}
