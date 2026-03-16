import 'package:blocdemoshopping/model/cart_item.dart';

class CartState {
  final List<CartItem> items;

  CartState({this.items = const []});

  double get totalAmount => items.fold(
    0,
    (previousValue, element) => previousValue + element.totalPrice,
  );

  int get totalItems => items.fold(
    0,
    (previousValue, element) => previousValue + element.quantity,
  );

  int get totalProducts => items.length;

  CartState copyWith({List<CartItem>? items}) {
    return CartState(items: items ?? this.items);
  }
}
