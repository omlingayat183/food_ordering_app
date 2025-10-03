import '../../models/menu_item.dart';

abstract class MenuState {}

class MenuLoading extends MenuState {}

class MenuLoaded extends MenuState {
  final List<MenuItem> items;
  MenuLoaded(this.items);
}

class MenuError extends MenuState {
  final String message;
  MenuError(this.message);
}
