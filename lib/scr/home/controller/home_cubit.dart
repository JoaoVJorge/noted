import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:note/scr/home/controller/home_presentation_event.dart';
import 'package:note/scr/home/controller/home_state.dart';
import 'package:note/shared/entities/book_entity.dart';
import 'package:note/shared/enums/book_status.dart';

class HomeCubit extends Cubit<HomeState> {
  final _presentationController =
      StreamController<HomePresentationEvent>.broadcast();

  Stream<HomePresentationEvent> get presentationEvents =>
      _presentationController.stream;

  HomeCubit() : super(const HomeState());

  Future<void> loadBooks() async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      // TODO: substituir pela fonte de dados real
      final books = <BookEntity>[];
      emit(state.copyWith(status: HomeStatus.loaded, books: books));
    } catch (e) {
      emit(
        state.copyWith(status: HomeStatus.error, errorMessage: e.toString()),
      );
      _presentationController.add(HomeShowErrorSnackbar(e.toString()));
    }
  }

  void selectFilter(BookStatus filter) {
    final next = state.selectedFilter == filter ? BookStatus.none : filter;
    emit(state.copyWith(selectedFilter: next));
  }

  void navigateToAddBook() {
    _presentationController.add(HomeNavigateToAddBook());
  }

  void navigateToBookDetail(String bookId) {
    _presentationController.add(HomeNavigateToBookDetail(bookId));
  }

  @override
  Future<void> close() {
    _presentationController.close();
    return super.close();
  }
}
