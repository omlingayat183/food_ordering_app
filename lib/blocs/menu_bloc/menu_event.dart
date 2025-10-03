abstract class MenuEvent {}

class LoadMenu extends MenuEvent {
  final int restaurantId;
  LoadMenu(this.restaurantId);
}
