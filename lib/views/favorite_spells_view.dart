import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spell_controller.dart';
import '../controllers/notification_service.dart';
import '../models/spell_model.dart';

class FavoriteSpellsView extends StatelessWidget {
  const FavoriteSpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final spellController = Get.find<SpellController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Spell'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (spellController.favoriteSpells.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'Belum ada spell favorit',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: spellController.favoriteSpells.length,
          itemBuilder: (context, index) {
            final spell = spellController.favoriteSpells[index];
            return _FavSpellTile(spell: spell);
          },
        );
      }),
    );
  }
}

class _FavSpellTile extends StatelessWidget {
  final SpellModel spell;
  const _FavSpellTile({required this.spell});

  @override
  Widget build(BuildContext context) {
    final spellController = Get.find<SpellController>();

    return ListTile(
      leading: SizedBox(
        width: 48,
        height: 48,
        child: spell.image.isNotEmpty
            ? Image.network(
                spell.image,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.auto_fix_high),
              )
            : const Icon(Icons.auto_fix_high),
      ),
      title: Text(
        spell.spell,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(spell.use),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () async {
          await spellController.removeFavorite(spell);
          await NotificationService.showDeleteNotification(
            spellName: spell.spell,
          );
        },
      ),
    );
  }
}
