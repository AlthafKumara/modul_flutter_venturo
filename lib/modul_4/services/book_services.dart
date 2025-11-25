import 'package:dio/dio.dart';
import 'package:flutter_venturo/modul_4/models/book_model.dart';


class BookServices {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://691ebc3fbb52a1db22bee06b.mockapi.io/api/',
      connectTimeout: Duration(seconds: 3),
      receiveTimeout: Duration(seconds: 3),
    ),
  );

  Future<List<Book>> getBooks() async {
    try {
      final response = await dio.get("book");

      final List<dynamic> data = response.data;

      final books = data.map((e) => Book.fromJson(e)).toList();

      if (books.isEmpty) {
        throw Exception("No books found");
      }
      return books;
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to get books");
    }
  }

  Future<List<Book>> getBooksByUser(int userId) async {
    try {
      final response = await dio.get(
        "book",
        queryParameters: {"user_id": userId},
      );

      final List<dynamic> data = response.data;

      final books = data.map((e) => Book.fromJson(e)).toList();
      print("Isi data User adalah $books");

      if (books.isEmpty) {
        throw Exception("No books found");
      }
      return books;
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to get books");
    }
  }

  Future<void> postBook(
    String title,
    String description,
    String genre,
    String writer,
    int userId,
  ) async {
    try {
      await dio.post(
        "book",
        data: {
          "title": title,
          "description": description,
          "genre": genre,
          "writer": writer,
          "user_id": userId,
        },
      );
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to post book");
    }
  }

  Future<void> updateBook(
    int id, {
    String? title,
    String? description,
    String? genre,
    String? writer,
  }) async {
    try {
      Map<String, dynamic> data = {};

      if (title != null) data["title"] = title;
      if (description != null) data["description"] = description;
      if (genre != null) data["genre"] = genre;
      if (writer != null) data["writer"] = writer;

      await dio.put("book/$id", data: data);
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to update book");
    }
  }

  Future<void> deleteBook(int id) async {
    try {
      await dio.delete("book/$id");
    } on DioException catch (e) {
      throw Exception(e.message ?? "Failed to delete book");
    }
  }
}
