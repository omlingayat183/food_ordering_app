import '../models/menu_item.dart';

class MenuRepository {
  Future<List<MenuItem>> fetchMenu(int restaurantId) async {
    await Future.delayed(const Duration(milliseconds: 800));

    if (restaurantId == 1) {
      return [
        MenuItem(
          id: 1,
          name: "Margherita Pizza",
          price: 199,
          description: "Classic cheese pizza",
          imageUrl: "https://picsum.photos/seed/margherita/200/200",
        ),
        MenuItem(
          id: 2,
          name: "Pepperoni Pizza",
          price: 249,
          description: "Spicy pepperoni with cheese",
          imageUrl: "https://picsum.photos/seed/pepperoni/200/200",
        ),
      ];
    } else if (restaurantId == 2) {
      return [
        MenuItem(
          id: 3,
          name: "Veggie Burger",
          price: 149,
          description: "Fresh lettuce, tomato, and cheese",
          imageUrl: "https://picsum.photos/seed/veggie/200/200",
        ),
        MenuItem(
          id: 4,
          name: "Cheese Burger",
          price: 179,
          description: "Juicy patty with melted cheese",
          imageUrl: "https://picsum.photos/seed/cheese/200/200",
        ),
      ];
    } else {
      return [
        MenuItem(
          id: 5,
          name: "Paneer Butter Masala",
          price: 249,
          description: "Rich paneer in buttery gravy",
          imageUrl: "https://picsum.photos/seed/paneer/200/200",
        ),
        MenuItem(
          id: 6,
          name: "Dal Tadka",
          price: 129,
          description: "Classic yellow dal with tadka",
          imageUrl: "https://picsum.photos/seed/dal/200/200",
        ),
      ];
    }
  }
}
