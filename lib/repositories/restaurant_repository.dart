import '../models/restaurant.dart';

class RestaurantRepository {
  Future<List<Restaurant>> fetchRestaurants() async {
    await Future.delayed(const Duration(seconds: 1)); 
    return [
      Restaurant(
        id: 1,
        name: "Pizza Palace",
        rating: 4.5,
        cuisine: "Italian",
        deliveryTime: "30 mins",
        imageUrl: "https://picsum.photos/seed/pizza/400/200",
      ),
      Restaurant(
        id: 2,
        name: "Burger Town",
        rating: 4.2,
        cuisine: "American",
        deliveryTime: "25 mins",
        imageUrl: "https://picsum.photos/seed/burger/400/200",
      ),
      Restaurant(
        id: 3,
        name: "Curry Express",
        rating: 4.8,
        cuisine: "Indian",
        deliveryTime: "35 mins",
        imageUrl: "https://picsum.photos/seed/curry/400/200",
      ),
    ];
  }
}
