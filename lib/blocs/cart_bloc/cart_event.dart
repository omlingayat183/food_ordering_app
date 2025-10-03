import '../../models/menu_item.dart';

abstract class CartEvent {}

class AddToCart extends CartEvent {
  final MenuItem item;
  AddToCart(this.item);
}

class RemoveFromCart extends CartEvent {
  final MenuItem item;
  RemoveFromCart(this.item);
}

class UpdateQuantity extends CartEvent {
  final MenuItem item;
  final int quantity;
  UpdateQuantity(this.item, this.quantity);
}

class ClearCart extends CartEvent {}
