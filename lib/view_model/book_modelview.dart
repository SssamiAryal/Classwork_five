import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/book_model.dart';
import '../state/book_state.dart';

final bookViewModelProvider =
    NotifierProvider<BookViewModel, BookState>(() {
  return BookViewModel();
});

class BookViewModel extends Notifier<BookState> {
  @override
  BookState build() {
    return BookState.initial();
  }

  Future<void> addBook(BookModel book) async {
    state = state.copyWith(isLoading: true);

    await Future.delayed(const Duration(seconds: 1));

    final updated = [...state.books, book];

    state = state.copyWith(
      isLoading: false,
      books: updated,
    );
  }
}