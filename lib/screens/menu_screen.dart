import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/menu_bloc/menu_bloc.dart';
import '../../blocs/menu_bloc/menu_event.dart';
import '../../blocs/menu_bloc/menu_state.dart';
import '../../blocs/cart_bloc/cart_bloc.dart';
import '../../blocs/cart_bloc/cart_event.dart';
import '../../models/menu_item.dart';
import 'cart_screen.dart';

class MenuScreen extends StatefulWidget {
  final int restaurantId;
  const MenuScreen({super.key, required this.restaurantId});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  void initState() {
    super.initState();
    context.read<MenuBloc>().add(LoadMenu(widget.restaurantId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<MenuBloc, MenuState>(
        builder: (context, state) {
          if (state is MenuLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MenuLoaded) {
            final menu = state.items;
            return ListView.builder(
              itemCount: menu.length,
              itemBuilder: (context, index) {
                final MenuItem item = menu[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Image.network(
                        item.imageUrl,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (item.description != null)
                                Text(
                                  item.description!,
                                  style: const TextStyle(color: Colors.grey),
                                ),
                              Text("₹${item.price.toStringAsFixed(2)}"),
                            ],
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart),
                        onPressed: () {
                          context.read<CartBloc>().add(AddToCart(item));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${item.name} added to cart")),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          } else if (state is MenuError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text("No menu available"));
        },
      ),
    );
  }
}
