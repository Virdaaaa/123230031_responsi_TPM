import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/spell_controller.dart';

import 'favorite_spells_view.dart';
import 'books_view.dart';

import '../controllers/auth_controller.dart';

class SpellsView extends StatelessWidget {
  SpellsView({super.key});

  final controller = Get.find<SpellController>();

  final favorite = Get.put<FavoriteController>(FavoriteController());

  final auth = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F2F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F2F7),
        elevation: 0,
        title: const Text(
          "Harry Potter Spells Gallery",
          style: TextStyle(
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              auth.logout();
            },
            icon: const Icon(
              Icons.logout,
              color: Colors.black,
            ),
          ),
        ],
      ),
      body: Obx(
        () => Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
          ),
          child: ListView.builder(
            itemCount: controller.spells.length,
            itemBuilder: (context, index) {
              final item = controller.spells[index];

              return Card(
                elevation: 2,
                color: Colors.white,
                margin: const EdgeInsets.symmetric(
                  vertical: 6,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: const Icon(
                    Icons.menu_book,
                    color: Colors.black54,
                  ),
                  title: Text(
                    item.spell,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    item.use,
                  ),
                  trailing: GetBuilder<FavoriteController>(
                    builder: (_) {
                      return IconButton(
                        onPressed: () {
                          favorite.toggleFavorite(item);
                        },
                        icon: Icon(
                          Icons.favorite,
                          color: favorite.isFavorite(item)
                              ? Colors.red
                              : Colors.black54,
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 199, 162, 222),
        onPressed: () {
          Get.to(() => const FavoriteSpellsView());
        },
        child: const Icon(
          Icons.favorite,
          color: Colors.red,
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15),
        child: SizedBox(
          height: 55,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {
              Get.off(() => const BooksView());
            },
            child: const Text(
              "Books",
              style: TextStyle(
                color: Color.fromARGB(255, 216, 213, 221),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FavoriteController extends GetxController {
  final favorites = <dynamic>[].obs;

  void toggleFavorite(dynamic item) {
    if (isFavorite(item)) {
      favorites.remove(item);
    } else {
      favorites.add(item);
    }
  }

  bool isFavorite(dynamic item) {
    return favorites.contains(item);
  }
}
