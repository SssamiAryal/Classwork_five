import 'package:uuid/uuid.dart';
import 'author_model.dart';

class BookModel {
  final String bookId;
  final String bookName;
  final String isbnNumber;
  final double bookPrice;
  final AuthorModel author;

  BookModel({
    String? bookId,
    required this.bookName,
    required this.isbnNumber,
    required this.bookPrice,
    required this.author,
  }) : bookId = bookId ?? const Uuid().v4();
}