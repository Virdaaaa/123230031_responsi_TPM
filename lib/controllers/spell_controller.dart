import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/spell_model.dart';

class SpellController extends GetxController {
  final spells = <SpellModel>[].obs;
  final favoriteSpells = <SpellModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  String _currentUsername = '';

  static const String _apiUrl =
      'https://potterapi-fedeperin.vercel.app/en/spells';

  @override
  void onInit() {
    super.onInit();
    _initController();
  }

  Future<void> _initController() async {
    final prefs = await SharedPreferences.getInstance();
    _currentUsername = prefs.getString('username') ?? 'default';
    await _openUserBox();
    _loadFavorites();
    fetchSpells();
  }

  String get _boxName => 'favorites_$_currentUsername';

  Future<void> _openUserBox() async {
    if (!Hive.isBoxOpen(_boxName)) {
      await Hive.openBox<SpellModel>(_boxName);
    }
  }

  Box<SpellModel> get _favBox => Hive.box<SpellModel>(_boxName);

  void _loadFavorites() {
    favoriteSpells.value = _favBox.values.toList();
  }

  Future<void> fetchSpells() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final response = await http.get(Uri.parse(_apiUrl));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        spells.value = data.map((e) => SpellModel.fromJson(e)).toList();
      } else {
        errorMessage.value = 'Gagal mengambil data: ${response.statusCode}';
      }
    } catch (e) {
      errorMessage.value = 'Terjadi kesalahan: $e';
    } finally {
      isLoading.value = false;
    }
  }

  bool isFavorite(SpellModel spell) {
    return _favBox.containsKey(spell.index);
  }

  Future<void> toggleFavorite(SpellModel spell) async {
    if (isFavorite(spell)) {
      await _favBox.delete(spell.index);
      favoriteSpells.removeWhere((s) => s.index == spell.index);
      Get.snackbar(
        'Removed',
        '${spell.spell} removed from favorites!',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );
    } else {
      await _favBox.put(spell.index, spell);
      favoriteSpells.add(spell);
      Get.snackbar(
        'Added!',
        '${spell.spell} added to favorites!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );
    }
    spells.refresh();
  }

  Future<void> removeFavorite(SpellModel spell) async {
    await _favBox.delete(spell.index);
    favoriteSpells.removeWhere((s) => s.index == spell.index);
    spells.refresh();
  }
}
