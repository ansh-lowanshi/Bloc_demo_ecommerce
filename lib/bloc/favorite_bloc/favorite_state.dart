import 'package:blocdemoshopping/model/product_model.dart';

class FavoriteState {
  final List<Product> items;

  FavoriteState({this.items = const []});

  FavoriteState copyWith({List<Product>? items}){
    return FavoriteState(items: items ?? this.items);
  }
}