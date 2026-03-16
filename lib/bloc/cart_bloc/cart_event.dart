import 'package:blocdemoshopping/model/product_model.dart';

abstract class CartEvent {}

class AddToCart extends CartEvent {
  final Product product;
  AddToCart(this.product);
}

class IncreaseQuantity extends CartEvent {
  final String productId;
  IncreaseQuantity(this.productId);
}

class DecreaseQuantity extends CartEvent {
  final String productId;
  DecreaseQuantity(this.productId);
}

class RemoveFromCart extends CartEvent {
  final String productId;
  RemoveFromCart(this.productId);
}

class ClearCart extends CartEvent {}
