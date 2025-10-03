import 'package:flutter_bloc/flutter_bloc.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(OrderInitial()) {
    on<PlaceOrder>(_onPlaceOrder);
  }

  Future<void> _onPlaceOrder(PlaceOrder event, Emitter<OrderState> emit) async {
    emit(OrderPlacing());
    try {
      await Future.delayed(const Duration(seconds: 2));
      final success = DateTime.now().second % 2 == 0; // Random success/failure
      if (success) {
        emit(OrderPlacedSuccess("Your order has been placed successfully!"));
      } else {
        emit(OrderPlacedFailure("Order failed. Please try again."));
      }
    } catch (_) {
      emit(OrderPlacedFailure("Something went wrong"));
    }
  }
}
