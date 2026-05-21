import 'package:get/get.dart';
import '../views/login_view.dart';
import '../views/books_view.dart';
import '../views/book_detail_view.dart';
import '../views/spells_view.dart';
import '../views/favorite_spells_view.dart';
import '../views/profile_view.dart';
import '../bindings/app_bindings.dart';

class AppRoutes {
  static const String login = '/login';
  static const String books = '/books';
  static const String bookDetail = '/book-detail';
  static const String spells = '/spells';
  static const String favoriteSpells = '/favorite-spells';
  static const String profile = '/profile';

  static final pages = [
    GetPage(
      name: login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: books,
      page: () => const BooksView(),
      binding: BooksBinding(),
    ),
    GetPage(
      name: bookDetail,
      page: () => const BookDetailView(),
    ),
    GetPage(
      name: spells,
      page: () => SpellsView(),
      binding: SpellsBinding(),
    ),
    GetPage(
      name: favoriteSpells,
      page: () => const FavoriteSpellsView(),
      binding: FavoriteBinding(),
    ),
    GetPage(
      name: profile,
      page: () => const ProfileView(),
    ),
  ];
}
