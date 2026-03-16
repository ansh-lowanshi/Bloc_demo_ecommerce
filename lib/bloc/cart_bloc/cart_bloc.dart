import 'package:blocdemoshopping/bloc/cart_bloc/cart_event.dart';
import 'package:blocdemoshopping/bloc/cart_bloc/cart_state.dart';
import 'package:blocdemoshopping/model/cart_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState()) {
    on<AddToCart>((event, emit) {
      final exist = state.items.any(
        (element) => element.product.id == event.product.id,
      );
      if (!exist) {
        final newItem = CartItem(product: event.product, quantity: 1);
        emit(state.copyWith(items: [...state.items, newItem]));
      }
    });
    on<IncreaseQuantity>((event, emit) {
      final index = state.items.indexWhere(
        (element) => element.product.id == event.productId,
      );
      if (index != -1) {
        final updatedItem = state.items[index].copyWith(
          quantity: state.items[index].quantity + 1,
        );
        final updatedList = List<CartItem>.from(state.items);
        updatedList[index] = updatedItem;
        emit(state.copyWith(items: updatedList));
      }
    });
    on<DecreaseQuantity>((event, emit) {
      final index = state.items.indexWhere(
        (element) => element.product.id == event.productId,
      );
      if (index != -1) {
        final currentItem = state.items[index];

        if (currentItem.quantity > 1) {
          final updateditem = currentItem.copyWith(
            quantity: state.items[index].quantity - 1,
          );
          final updatedList = List<CartItem>.from(state.items);
          updatedList[index] = updateditem;
          emit(state.copyWith(items: updatedList));
        }
      }
    });
    on<RemoveFromCart>((event, emit) {
      final index = state.items.indexWhere(
        (element) => element.product.id == event.productId,
      );
      if (index != -1) {
        final currentItem = state.items[index];

        if (currentItem.quantity == 1) {
          final updatedList = List<CartItem>.from(state.items);
          updatedList[index] = updatedList.removeAt(index);
          emit(state.copyWith(items: updatedList));
        }
      }
    });
    on<ClearCart>((event, emit) {
      emit(state.copyWith(items: []));
    });
  }
}
