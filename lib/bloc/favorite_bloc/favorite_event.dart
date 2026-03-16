import 'package:blocdemoshopping/model/product_model.dart';

abstract class FavoriteEvent {}

class AddToFavorite extends FavoriteEvent {
  final Product product;
  AddToFavorite(this.product);
}

class RemoveFromFavorite extends FavoriteEvent {
  final Product product;
  RemoveFromFavorite(this.product);
}
