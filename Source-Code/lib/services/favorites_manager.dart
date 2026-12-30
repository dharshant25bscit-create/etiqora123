import 'package:flutter/foundation.dart';
import 'firestore_service.dart';

enum FavoriteType {
  country,
  guide,
  tip,
}

class FavoriteItem {
  const FavoriteItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.flag,
    this.countryId,
    this.tipTopic,
  });

  final String id;
  final FavoriteType type;
  final String title;
  final String subtitle;
  final String flag;
  final String? countryId;
  final String? tipTopic;
}

class FavoritesManager extends ChangeNotifier {
  FavoritesManager._();

  static final FavoritesManager instance = FavoritesManager._();

  final Map<String, FavoriteItem> _items = {};
  FirestoreService _firestore = FirestoreService();

  void configureFirestore(FirestoreService service) {
    _firestore = service;
  }

  Future<void> loadFromFirestore({String? uid}) async {
    try {
      final remote = await _firestore.fetchFavorites(uid: uid);
      if (remote.isEmpty) return;
      _items
        ..clear()
        ..addEntries(remote.map((item) => MapEntry(item.id, item)));
      notifyListeners();
    } catch (_) {
      // Keep local in-memory state if Firestore is unavailable.
    }
  }

  List<FavoriteItem> get all => _items.values.toList().reversed.toList();

  List<FavoriteItem> byType(FavoriteType type) =>
      all.where((item) => item.type == type).toList();

  int get count => _items.length;

  bool isSaved(String id) => _items.containsKey(id);

  /// Returns `true` if the item is now saved, or `false` if removed.
  bool toggle(FavoriteItem item) {
    final saved = !_items.containsKey(item.id);
    if (saved) {
      _items[item.id] = item;
      _firestore.saveFavorite(item).catchError((_) {});
    } else {
      _items.remove(item.id);
      _firestore.deleteFavorite(item.id).catchError((_) {});
    }
    notifyListeners();
    return saved;
  }

  void remove(String id) {
    if (_items.remove(id) != null) {
      _firestore.deleteFavorite(id).catchError((_) {});
      notifyListeners();
    }
  }

  void clear() {
    if (_items.isNotEmpty) {
      _items.clear();
      notifyListeners();
    }
  }
}
