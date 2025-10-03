import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_order/blocs/cart_bloc/cart_bloc.dart';
import 'package:food_order/blocs/cart_bloc/cart_event.dart';
import 'package:food_order/blocs/cart_bloc/cart_state.dart';
import 'package:food_order/models/cart_item.dart';
import 'package:food_order/models/menu_item.dart';

void main() {
  group('CartBloc', () {
    late CartBloc bloc;
    final testItem = MenuItem(
      id: 1,
      name: 'Test Dish',
      price: 100,
      description: 'Delicious',
      imageUrl: 'https://picsum.photos/200',
    );

    setUp(() {
      bloc = CartBloc();
    });

    tearDown(() {
      bloc.close();
    });

    blocTest<CartBloc, CartState>(
      'emits updated CartState with 1 item when AddToCart is added',
      build: () => bloc,
      act: (bloc) => bloc.add(AddToCart(testItem)),
      expect: () => [
        isA<CartState>().having(
          (s) => s.cartItems.length,
          'cart length',
          1,
        ),
      ],
    );

    blocTest<CartBloc, CartState>(
      'emits updated CartState with empty cart when RemoveFromCart is added',
      build: () => bloc,
      seed: () => CartState(cartItems: [
        CartItem(item: testItem, quantity: 1),
      ]),
      act: (bloc) => bloc.add(RemoveFromCart(testItem)),
      expect: () => [
        isA<CartState>().having(
          (s) => s.cartItems.isEmpty,
          'cart empty',
          true,
        ),
      ],
    );
  });
}
