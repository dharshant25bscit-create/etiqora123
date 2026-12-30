import 'package:flutter/foundation.dart';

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
    } else {
      _items.remove(item.id);
    }
    notifyListeners();
    return saved;
  }

  void remove(String id) {
    if (_items.remove(id) != null) {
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
