import 'package:blocdemoshopping/bloc/favorite_bloc/favorite_event.dart';
import 'package:blocdemoshopping/bloc/favorite_bloc/favorite_state.dart';
import 'package:blocdemoshopping/model/product_model.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  FavoriteBloc() : super(FavoriteState()) {
    on<AddToFavorite>((event, emit) {
      final exist = state.items.any(
        (element) => element.id == event.product.id,
      );
      if (!exist) {
        emit(state.copyWith(items: [...state.items, event.product]));
      }
    });
    on<RemoveFromFavorite>((event, emit) {
      final index = state.items.indexWhere(
        (element) => element.id == event.product.id,
      );
      if (index != -1) {
        List<Product> updatedlist = List<Product>.from(state.items);
        updatedlist[index] = updatedlist.removeAt(index);
        emit(state.copyWith(items: [...state.items, event.product]));
      }
    });
  }
}
