import '../../models/cart_item.dart';

class CartState {
  final List<CartItem> cartItems;

  CartState({required this.cartItems});

  double get totalPrice =>
      cartItems.fold(0, (sum, item) => sum + (item.item.price * item.quantity));
}
