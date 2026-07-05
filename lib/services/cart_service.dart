import '../models/flower.dart';

class CartItem {
  final Flower flower;
  int quantity;

  CartItem({
    required this.flower,
    this.quantity = 1,
  });

  double get totalPrice => flower.price * quantity;
}

class CartService {
  CartService._internal();

  static final CartService instance = CartService._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  // ================= TAMBAH KE KERANJANG =================

  void addToCart(Flower flower) {
    final index = _items.indexWhere(
      (item) => item.flower.id == flower.id,
    );

    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(
        CartItem(
          flower: flower,
          quantity: 1,
        ),
      );
    }
  }

  // ================= HAPUS =================

  void remove(CartItem item) {
    _items.remove(item);
  }

  // ================= TAMBAH JUMLAH =================

  void increase(CartItem item) {
    item.quantity++;
  }

  // ================= KURANGI JUMLAH =================

  void decrease(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }
  }

  // ================= KOSONGKAN =================

  void clear() {
    _items.clear();
  }

  // ================= TOTAL HARGA =================

  double get total {
    double total = 0;

    for (final item in _items) {
      total += item.totalPrice;
    }

    return total;
  }

  // ================= TOTAL ITEM =================

  int get totalItem {
    int total = 0;

    for (final item in _items) {
      total += item.quantity;
    }

    return total;
  }

  bool get isEmpty => _items.isEmpty;

  bool get isNotEmpty => _items.isNotEmpty;
}