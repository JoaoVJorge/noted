import 'package:equatable/equatable.dart';
import 'package:note/shared/entities/book_entity.dart';
import 'package:note/shared/enums/book_status.dart';

enum HomeStatus { initial, loading, loaded, error }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<BookEntity> books;
  final BookStatus selectedFilter;
  final String? errorMessage;

  const HomeState({
    this.status = HomeStatus.initial,
    this.books = const [],
    this.selectedFilter = BookStatus.none,
    this.errorMessage,
  });

  int get readingCount =>
      books.where((b) => b.category == BookStatus.reading).length;
  int get completedCount =>
      books.where((b) => b.category == BookStatus.completed).length;
  int get favoriteCount =>
      books.where((b) => b.category == BookStatus.favorite).length;
  int get wantToReadCount =>
      books.where((b) => b.category == BookStatus.wantToRead).length;

  List<BookEntity> get filteredBooks => selectedFilter == BookStatus.none
      ? books
      : books.where((b) => b.category == selectedFilter).toList();

  HomeState copyWith({
    HomeStatus? status,
    List<BookEntity>? books,
    BookStatus? selectedFilter,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      books: books ?? this.books,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, books, selectedFilter, errorMessage];
}
