import '../models/flower.dart';

class WishlistService {
  WishlistService._();

  static final WishlistService instance = WishlistService._();

  final List<Flower> _items = [];

  List<Flower> get items => List.unmodifiable(_items);

  bool isFavorite(Flower flower) {
    return _items.any((item) => item.id == flower.id);
  }

  void toggleFavorite(Flower flower) {
    if (isFavorite(flower)) {
      _items.removeWhere((item) => item.id == flower.id);
    } else {
      _items.add(flower);
    }
  }

  void remove(Flower flower) {
    _items.removeWhere((item) => item.id == flower.id);
  }

  void clear() {
    _items.clear();
  }
}