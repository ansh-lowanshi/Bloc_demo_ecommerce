import 'package:blocdemoshopping/bloc/cart_bloc/cart_bloc.dart';
import 'package:blocdemoshopping/bloc/cart_bloc/cart_event.dart';
import 'package:blocdemoshopping/bloc/cart_bloc/cart_state.dart';
import 'package:blocdemoshopping/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProdutDetails extends StatelessWidget {
  final Product product;

  const ProdutDetails({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        final cartItems = state.items;
        final isInCart = cartItems.any(
          (element) => element.product.id == product.id,
        );
        return Column(
          children: [
            SizedBox(height: 10),
            SizedBox(
              height: 320,
              child: Container(
                padding: EdgeInsets.all(10),
                width: 180,
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade400,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: ThemeData().highlightColor),
                ),
                margin: EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(18),
                      child: Image(
                        image: AssetImage('assets/images/${product.image}'),
                        width: double.infinity,
                      ),
                    ),
                    SizedBox(height: 3),

                    Column(
                      children: [
                        Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 15),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '₹${product.price.ceil()}',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),

                            GestureDetector(
                              onTap: isInCart
                                  ? null
                                  : () {
                                      context.read<CartBloc>().add(
                                        AddToCart(product),
                                      );
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            '${product.name} added to Cart',
                                          ),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    },
                              child: Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: isInCart
                                      ? Colors.grey.shade300
                                      : Colors.grey.shade300,
                                ),
                                child: Icon(
                                  isInCart
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isInCart ? Colors.redAccent : Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: () {
                            context.read<CartBloc>().add(
                                      AddToCart(product),
                                    );
                          },

                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(double.infinity, 40),
                          ),
                          child: Text(!isInCart ? "Add To Cart" : "In Cart"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
