import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_shop/features/products/data/datasources/remotes_ds.dart';
import 'package:test_shop/features/products/data/repositories/product_repository.dart';
import 'package:test_shop/features/products/presentation/bloc/products_bloc.dart';
import 'package:test_shop/features/products/presentation/pages/widget/header.dart';
import 'package:test_shop/features/products/presentation/pages/widget/product_card.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final productBloc = ProductsBloc(
    ProductRepositoryImplementation(
      remoteDSImplentation: ProductsRemoteDSImplentation(),
    ),
  );
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    productBloc.add(ProductFetchEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Header(),
                SizedBox(height: 10),
                BlocBuilder(
                  bloc: productBloc,
                  builder: (context, state) {
                    print(state);
                    if (state is ProductLoading) {
                      return Column(
                        children: [Center(child: CircularProgressIndicator())],
                      );
                    }
                    if (state is ProductError) {
                      return Center(child: Text(state.errorMessage));
                    }
                    if (state is ProductLoaded) {
                      return SizedBox(
                        height: MediaQuery.of(context).size.height - 100,
                        child: GridView.builder(
                          itemCount: state.products.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                                mainAxisExtent: 220,
                              ),

                          itemBuilder: (context, index) {
                            final e = state.products[index];
                            return ProductCard(
                              imageUrl: e.image[0],
                              productTitle: e.title,
                              pricing: e.price.toDouble(),
                              rating: e.rating.toDouble(),
                            );
                          },
                        ),
                      );
                    }

                    return SizedBox();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
