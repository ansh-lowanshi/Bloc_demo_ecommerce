import 'package:blocdemoshopping/bloc/cart_bloc/cart_bloc.dart';
import 'package:blocdemoshopping/bloc/cart_bloc/cart_state.dart';
import 'package:blocdemoshopping/model/product_model.dart';
import 'package:blocdemoshopping/widgets/produt_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final dummyProduts = [
      Product(
        id: '1',
        name: 'Storio Octopus Plushie',
        price: 99,
        image: 'toy.jpg',
      ),
      Product(id: '2', name: 'Helicopter', price: 27, image: 'toy2.jpg'),
      Product(
        id: '3',
        name: 'Mr. Robot Talk Back',
        price: 699,
        image: 'toy3.jpg',
      ),
      Product(id: '4', name: 'Zwst 4 Toy', price: 299, image: 'toy4.jpg'),
      Product(
        id: '5',
        name: 'Iron Man Action Figure',
        price: 999,
        image: 'toy5.jpg',
      ),
      Product(
        id: '6',
        name: 'Monster Buggy',
        price: 499,
        image: 'toy6.jpg',
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping App'),
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              return Padding(
                padding: EdgeInsetsGeometry.all(10),
                child: IconButton(
                  onPressed: () {},
                  icon: Badge(
                    label: Text(state.items.length.toString()),
                    child: Icon(Icons.notifications),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Latest Produts', style: TextStyle(fontSize: 19)),
                  // TextButton(onPressed: () {}, child: Text('See all')),
                ],
              ),
              Container(
                width: double.infinity,
                height: 340,
                child: ListView(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  children: [
                    ProdutDetails(
                      product: Product(
                        id: '1',
                        name: 'Storio Octopus Plushie',
                        price: 99,
                        image: 'toy.jpg',
                      ),
                    ),
                    ProdutDetails(
                      product: Product(
                        id: '2',
                        name: 'Helicopter',
                        price: 27,
                        image: 'toy2.jpg',
                      ),
                    ),
                    ProdutDetails(
                      product: Product(
                        id: '3',
                        name: 'Mr. Robot Talk Back',
                        price: 699,
                        image: 'toy3.jpg',
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('All Produts', style: TextStyle(fontSize: 19)),
                  TextButton(onPressed: () {}, child: Text('See all')),
                ],
              ),
              SizedBox(height: 10),
              GridView.builder(
                itemCount: dummyProduts.length,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 340,
                ),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final product = dummyProduts[index];
                  return ProdutDetails(product: product);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
