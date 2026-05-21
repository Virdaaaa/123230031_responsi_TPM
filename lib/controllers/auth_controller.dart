import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;
  final usernameError = ''.obs;
  final passwordError = ''.obs;

  static const String _validPassword = '123230031';
  static const String _prefKeyLoggedIn = 'is_logged_in';
  static const String _prefKeyUsername = 'username';

  String get currentUsername {
    return usernameController.text;
  }

  @override
  void onInit() {
    super.onInit();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool(_prefKeyLoggedIn) ?? false;
    if (isLoggedIn) {
      final savedUsername = prefs.getString(_prefKeyUsername) ?? '';
      usernameController.text = savedUsername;
      Get.offAllNamed('/books');
    }
  }

  Future<String> getSavedUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_prefKeyUsername) ?? '';
  }

  Future<void> login() async {
    usernameError.value = '';
    passwordError.value = '';

    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    bool hasError = false;

    if (username.isEmpty) {
      usernameError.value = 'Username tidak boleh kosong!';
      hasError = true;
    } else if (username.length < 5) {
      usernameError.value = 'Username minimal 5 karakter!';
      hasError = true;
    }

    if (password.isEmpty) {
      passwordError.value = 'Password tidak boleh kosong!';
      hasError = true;
    } else if (password != _validPassword) {
      passwordError.value = 'Password salah! Gunakan NIM kamu.';
      hasError = true;
    }

    if (hasError) return;

    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefKeyLoggedIn, true);
    await prefs.setString(_prefKeyUsername, username);

    isLoading.value = false;

    Get.snackbar(
      'Berhasil!',
      'Selamat datang, $username!',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );

    await Future.delayed(const Duration(milliseconds: 500));
    Get.offAllNamed('/books');
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefKeyLoggedIn, false);
    usernameController.clear();
    passwordController.clear();
    Get.offAllNamed('/login');
    Future.delayed(const Duration(milliseconds: 300), () {
      Get.snackbar(
        'Berhasil!',
        'Logged out successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    });
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
