import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/book_model.dart';

class BookController extends GetxController {
  final books = <BookModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  static const String _apiUrl =
      'https://potterapi-fedeperin.vercel.app/en/books';

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
  }

  Future<void> fetchBooks() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final response = await http.get(Uri.parse(_apiUrl));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        books.value = data.map((e) => BookModel.fromJson(e)).toList();
      } else {
        errorMessage.value = 'Gagal mengambil data: ${response.statusCode}';
      }
    } catch (e) {
      errorMessage.value = 'Terjadi kesalahan: $e';
    } finally {
      isLoading.value = false;
    }
  }
}
