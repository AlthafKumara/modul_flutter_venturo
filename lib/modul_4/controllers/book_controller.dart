import 'package:flutter/material.dart';
import 'package:flutter_venturo/modul_4/core/widget/dialog.dart';
import 'package:flutter_venturo/modul_4/models/book_model.dart';
import 'package:flutter_venturo/modul_4/models/user_model.dart';
import 'package:flutter_venturo/modul_4/routes/route_name.dart';
import 'package:flutter_venturo/modul_4/services/book_services.dart';
import 'package:get/get.dart';

import 'package:hive/hive.dart';

class BookController extends GetxController {
  final titlecontroller = TextEditingController();
  final descriptioncontroller = TextEditingController();
  final genrecontroller = TextEditingController();
  final writercontroller = TextEditingController();

  var title = "".obs;
  var description = "".obs;
  var genre = "".obs;
  var writer = "".obs;
  int userId = 0;

  final BookServices bookServices = BookServices();
  var userbooks = <Book>[].obs;
  var allbooks = <Book>[].obs;

  var isLoading = false.obs;

  Future<void> loadalldata() async {
    final box = Hive.box<UserModel>("user");
    final currentUser = box.get("currentUser");

    await Future.wait([getAllBooks(), getUserBook(currentUser!.id)]);
  }

  Future<void> getAllBooks() async {
    isLoading.value = true;

    try {
      final result = await bookServices.getBooks();

      allbooks.assignAll(result);
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getUserBook(int id) async {
    isLoading.value = true;

    try {
      final result = await bookServices.getBooksByUser(id);
      userbooks.assignAll(result);
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> postBook() async {
    final box = Hive.box<UserModel>("user");
    final currentUser = box.get("currentUser");

    final title = titlecontroller.text.trim();
    final description = descriptioncontroller.text.trim();
    final genre = genrecontroller.text.trim();
    final writer = writercontroller.text.trim();
    userId = currentUser!.id;

    try {
      if (title.isEmpty ||
          description.isEmpty ||
          genre.isEmpty ||
          writer.isEmpty) {
        showSnack("Error", "Please fill the fields", Colors.red);
        return;
      }

      isLoading.value = true;
      await bookServices.postBook(title, description, genre, writer, userId);

      titlecontroller.clear();
      descriptioncontroller.clear();
      genrecontroller.clear();
      writercontroller.clear();

      showSnack("Success", "Submit successfully", Colors.green);

      await Future.delayed(Duration(seconds: 2), () {
        Get.offAllNamed(RouteName.home);
      });
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  void preload(Book book) {
    titlecontroller.text = book.title;
    descriptioncontroller.text = book.description;
    genrecontroller.text = book.genre;
    writercontroller.text = book.writer;
  }

  Future<void> updateBook(int bookId) async {
    final title = titlecontroller.text.trim();
    final description = descriptioncontroller.text.trim();
    final genre = genrecontroller.text.trim();
    final writer = writercontroller.text.trim();

    try {
      if (title.isEmpty &&
          description.isEmpty &&
          genre.isEmpty &&
          writer.isEmpty) {
        showSnack("Error", "Tidak ada data yang diubah", Colors.red);
        return;
      }

      isLoading.value = true;

      await bookServices.updateBook(
        bookId,
        title: title.isNotEmpty ? title : null,
        description: description.isNotEmpty ? description : null,
        genre: genre.isNotEmpty ? genre : null,
        writer: writer.isNotEmpty ? writer : null,
      );

      showSnack("Success", "Update successfully", Colors.green);

      await Future.delayed(Duration(seconds: 1), () {
        Get.offAllNamed(RouteName.home);
      });
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteBook(int bookId) async {
    try {
      isLoading.value = true;

      await bookServices.deleteBook(bookId);

      showSnack("Success", "Delete successfully", Colors.green);

      await Future.delayed(Duration(seconds: 1), () {
        Get.offAllNamed(RouteName.home);
      });
    } catch (e) {
      print(e);
      showSnack("Error", "Failed to delete book", Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadalldata();
  }
}
