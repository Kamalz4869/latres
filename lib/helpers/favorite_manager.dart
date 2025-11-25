import 'package:flutter/foundation.dart';
import '../models/amiibo.dart';
import 'local_storage.dart';

class FavoriteManager {
  FavoriteManager._private();
  static final FavoriteManager instance = FavoriteManager._private();

  final ValueNotifier<List<Amiibo>> favorites = ValueNotifier<List<Amiibo>>([]);

  Future<void> loadFromStorage() async {
    final loaded = await LocalStorage.loadFavorites();
    favorites.value = loaded;
  }

  Future<void> toggleFavorite(Amiibo item) async {
    final list = List<Amiibo>.from(favorites.value);
    if (list.contains(item)) {
      list.remove(item);
    } else {
      list.add(item);
    }
    favorites.value = list;
    await LocalStorage.saveFavorites(list);
  }

  bool isFavorite(Amiibo item) {
    return favorites.value.contains(item);
  }

  Future<void> remove(Amiibo item) async {
    final list = List<Amiibo>.from(favorites.value);
    list.remove(item);
    favorites.value = list;
    await LocalStorage.saveFavorites(list);
  }
}
