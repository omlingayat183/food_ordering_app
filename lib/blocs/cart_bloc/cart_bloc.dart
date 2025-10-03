import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_event.dart';
import 'cart_state.dart';
import '../../models/cart_item.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState(cartItems: [])) {
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<UpdateQuantity>(_onUpdateQuantity);
    on<ClearCart>(_onClearCart);
  }

  void _onAddToCart(AddToCart event, Emitter<CartState> emit) {
    final updatedItems = List<CartItem>.from(state.cartItems);
    final index = updatedItems.indexWhere((c) => c.item.id == event.item.id);

    if (index >= 0) {
      updatedItems[index] =
          updatedItems[index].copyWith(quantity: updatedItems[index].quantity + 1);
    } else {
      updatedItems.add(CartItem(item: event.item, quantity: 1));
    }
    emit(CartState(cartItems: updatedItems));
  }

  void _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) {
    final updatedItems = state.cartItems.where((c) => c.item.id != event.item.id).toList();
    emit(CartState(cartItems: updatedItems));
  }

  void _onUpdateQuantity(UpdateQuantity event, Emitter<CartState> emit) {
    final updatedItems = state.cartItems.map((c) {
      if (c.item.id == event.item.id) {
        return c.copyWith(quantity: event.quantity);
      }
      return c;
    }).where((c) => c.quantity > 0).toList();
    emit(CartState(cartItems: updatedItems));
  }

  void _onClearCart(ClearCart event, Emitter<CartState> emit) {
    emit(CartState(cartItems: []));
  }
}
