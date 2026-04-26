import 'package:note/shared/enums/book_status.dart';

sealed class HomePresentationEvent {}

class HomeNavigateToAddBook extends HomePresentationEvent {}

class HomeNavigateToBookDetail extends HomePresentationEvent {
  final String bookId;
  HomeNavigateToBookDetail(this.bookId);
}

class HomeShowFilterSheet extends HomePresentationEvent {
  final BookStatus filter;
  HomeShowFilterSheet(this.filter);
}

class HomeShowErrorSnackbar extends HomePresentationEvent {
  final String message;
  HomeShowErrorSnackbar(this.message);
}
