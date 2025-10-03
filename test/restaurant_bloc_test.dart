import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_order/blocs/restaurant_bloc/restaurant_bloc.dart';
import 'package:food_order/blocs/restaurant_bloc/restaurant_event.dart';
import 'package:food_order/blocs/restaurant_bloc/restaurant_state.dart';
import 'package:food_order/repositories/restaurant_repository.dart';

void main() {
  group('RestaurantBloc', () {
    late RestaurantRepository repository;
    late RestaurantBloc bloc;

    setUp(() {
      repository = RestaurantRepository();
      bloc = RestaurantBloc(repository);
    });

    blocTest<RestaurantBloc, RestaurantState>(
      'emits [RestaurantLoading, RestaurantLoaded] when LoadRestaurants is added',
      build: () => bloc,
      act: (bloc) => bloc.add(LoadRestaurants()),
      expect: () => [
        isA<RestaurantLoading>(),
        isA<RestaurantLoaded>(),
      ],
    );
  });
}
