import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/author_model.dart';
import '../models/book_model.dart';
import '../view_model/book_modelview.dart';

class BookScreen extends ConsumerStatefulWidget {
  const BookScreen({super.key});

  @override
  ConsumerState<BookScreen> createState() => _BookScreenState();
}

class _BookScreenState extends ConsumerState<BookScreen> {
  final nameController = TextEditingController();
  final isbnController = TextEditingController();
  final priceController = TextEditingController();

  AuthorModel? selectedAuthor;

  void showMessage(String text) {
    final overlay = Overlay.of(context);

    final entry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 40,
        left: 20,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              text,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );

    overlay.insert(entry);

    Future.delayed(const Duration(seconds: 2), () {
      entry.remove();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(bookViewModelProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A90E2),
        title: const Text("Book Screen"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: "Book Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: isbnController,
                      decoration: InputDecoration(
                        labelText: "ISBN Number",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: priceController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Book Price",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<AuthorModel>(
                      value: selectedAuthor,
                      decoration: InputDecoration(
                        labelText: "Select Author",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      items: state.authors
                          .map(
                            (a) => DropdownMenuItem(
                              value: a,
                              child: Text(a.authorName),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedAuthor = value;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4A90E2),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          if (selectedAuthor == null ||
                              nameController.text.isEmpty ||
                              isbnController.text.isEmpty ||
                              priceController.text.isEmpty) {
                            return;
                          }

                          final book = BookModel(
                            bookName: nameController.text,
                            isbnNumber: isbnController.text,
                            bookPrice:
                                double.tryParse(priceController.text) ?? 0,
                            author: selectedAuthor!,
                          );

                          ref
                              .read(bookViewModelProvider.notifier)
                              .addBook(book);

                          showMessage("Book Added Successfully");

                          nameController.clear();
                          isbnController.clear();
                          priceController.clear();

                          setState(() {
                            selectedAuthor = null;
                          });
                        },
                        child: const Text("Add Book"),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              if (state.isLoading)
                const CircularProgressIndicator(),

              const SizedBox(height: 10),

              state.books.isEmpty
                  ? const Text(
                      "No Books Added",
                      style: TextStyle(color: Colors.grey),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.books.length,
                      itemBuilder: (context, index) {
                        final book = state.books[index];

                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(book.bookName),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("ISBN: ${book.isbnNumber}"),
                                Text("Price: Rs ${book.bookPrice}"),
                                Text("Author: ${book.author.authorName}"),
                              ],
                            ),

                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                ref
                                    .read(bookViewModelProvider.notifier)
                                    .deleteBook(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }
}