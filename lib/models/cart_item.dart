import 'menu_item.dart';

class CartItem {
  final MenuItem item;
  final int quantity;

  CartItem({required this.item, required this.quantity});

  CartItem copyWith({MenuItem? item, int? quantity}) {
    return CartItem(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
    );
  }
}
