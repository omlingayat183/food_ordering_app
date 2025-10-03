import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_order/blocs/menu_bloc/menu_bloc.dart';
import 'package:food_order/blocs/menu_bloc/menu_event.dart';
import 'package:food_order/blocs/menu_bloc/menu_state.dart';
import 'package:food_order/repositories/menu_repository.dart';

void main() {
  group('MenuBloc', () {
    late MenuRepository repository;
    late MenuBloc bloc;

    setUp(() {
      repository = MenuRepository();
      bloc = MenuBloc(repository);
    });

    blocTest<MenuBloc, MenuState>(
      'emits [MenuLoading, MenuLoaded] when LoadMenu is added',
      build: () => bloc,
      act: (bloc) => bloc.add(LoadMenu(1)),
      expect: () => [
        isA<MenuLoading>(),
        isA<MenuLoaded>(),
      ],
    );
  });
}
