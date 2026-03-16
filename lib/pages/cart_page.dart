import 'package:blocdemoshopping/bloc/cart_bloc/cart_bloc.dart';
import 'package:blocdemoshopping/bloc/cart_bloc/cart_event.dart';
import 'package:blocdemoshopping/bloc/cart_bloc/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        if (state.items.isEmpty) {
          return Center(child: Text("Cart is Empty, add Items from Home Page"));
        }
        return Scaffold(
          appBar: AppBar(
            title: Text('Shopping App'),
            actions: [
              Padding(
                padding: EdgeInsetsGeometry.all(10),
                child: IconButton(
                  onPressed: () {
                    context.read<CartBloc>().add(ClearCart());
                  },
                  icon: Icon(Icons.remove_shopping_cart),
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: state.items.length,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    return ListTile(
                      title: Text(
                        item.product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        "₹ ${item.product.price.ceil().toString()}",
                      ),
                      leading: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(16),
                        child: Image.asset(
                          "assets/images/${item.product.image}",
                          width: 65,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              context.read<CartBloc>().add(
                                DecreaseQuantity(item.product.id),
                              );
                            },
                            icon: Icon(Icons.remove),
                          ),
                          Text(
                            item.quantity.toString(),
                            style: TextStyle(fontSize: 15),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<CartBloc>().add(
                                IncreaseQuantity(item.product.id),
                              );
                            },
                            icon: Icon(Icons.add),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          bottomSheet: Container(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total ', style: TextStyle(fontSize: 18)),
                    Text(
                      '₹${state.totalAmount.ceil()}',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},

                        style: ElevatedButton.styleFrom(
                          backgroundColor: ThemeData().secondaryHeaderColor,
                        ),
                        child: Text('Proced to Order'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
