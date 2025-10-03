abstract class OrderState {}

class OrderInitial extends OrderState {}

class OrderPlacing extends OrderState {}

class OrderPlacedSuccess extends OrderState {
  final String message;
  OrderPlacedSuccess(this.message);
}

class OrderPlacedFailure extends OrderState {
  final String message;
  OrderPlacedFailure(this.message);
}
