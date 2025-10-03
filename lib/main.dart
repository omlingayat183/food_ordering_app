import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/restaurant_bloc/restaurant_bloc.dart';
import 'blocs/restaurant_bloc/restaurant_event.dart';
import 'blocs/menu_bloc/menu_bloc.dart';
import 'blocs/cart_bloc/cart_bloc.dart';
import 'blocs/order_bloc/order_bloc.dart';
import 'repositories/restaurant_repository.dart';
import 'repositories/menu_repository.dart';
import 'screens/restaurant_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    final restaurantRepo = RestaurantRepository();
    final menuRepo = MenuRepository();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: restaurantRepo),
        RepositoryProvider.value(value: menuRepo),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                RestaurantBloc(restaurantRepo)..add(LoadRestaurants()),
          ),
          BlocProvider(
            create: (context) => MenuBloc(menuRepo),
          ),
          BlocProvider(
            create: (context) => CartBloc(),
          ),
          BlocProvider(
            create: (context) => OrderBloc(),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Food Ordering Demo',
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.green,
          ),
          home: const RestaurantListScreen(),
        ),
      ),
    );
  }
}
