import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/product_bloc.dart';
import '../bloc/product_event.dart';
import '../bloc/product_state.dart';

import '../../../../injection_container.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ProductBloc(getProducts: sl(), syncProducts: sl())
            ..add(LoadProducts()),

      child: Scaffold(
        appBar: AppBar(title: const Text('Offline Products')),

        body: BlocBuilder<ProductBloc, ProductState>(
          builder: (context, state) {
            if (state is ProductLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ProductError) {
              return Center(child: Text(state.message));
            }

            if (state is ProductLoaded) {
              return Column(
                children: [
                  if (state.isOffline)
                    const MaterialBanner(
                      content: Text('Showing cached products'),
                      actions: [SizedBox.shrink()],
                    ),

                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        context.read<ProductBloc>().add(RefreshProducts());
                      },

                      child: ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: state.products.length,

                        itemBuilder: (context, index) {
                          final product = state.products[index];

                          return ListTile(
                            title: Text(product.title),
                            subtitle: Text(product.description),
                            trailing: Text('\$${product.price}'),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
