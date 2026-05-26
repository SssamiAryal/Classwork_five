import '../models/book_model.dart';
import '../models/author_model.dart';

class BookState {
  final bool isLoading;
  final List<BookModel> books;
  final List<AuthorModel> authors;

  BookState({
    required this.isLoading,
    required this.books,
    required this.authors,
  });

  factory BookState.initial() {
    return BookState(
      isLoading: false,
      books: [],
      authors: [
        AuthorModel(authorName: "J.K Rowling"),
        AuthorModel(authorName: "Paulo Coelho"),
        AuthorModel(authorName: "Robert Kiyosaki"),
      ],
    );
  }

  BookState copyWith({
    bool? isLoading,
    List<BookModel>? books,
    List<AuthorModel>? authors,
  }) {
    return BookState(
      isLoading: isLoading ?? this.isLoading,
      books: books ?? this.books,
      authors: authors ?? this.authors,
    );
  }
}