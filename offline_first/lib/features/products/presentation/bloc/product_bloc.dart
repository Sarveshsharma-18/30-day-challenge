import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/sync_products.dart';

import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProducts getProducts;
  final SyncProducts syncProducts;

  ProductBloc({required this.getProducts, required this.syncProducts})
    : super(ProductInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<RefreshProducts>(_onRefreshProducts);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());

    try {
      // STEP 1: Read local database first
      final cachedProducts = await getProducts();

      if (cachedProducts.isNotEmpty) {
        emit(ProductLoaded(products: cachedProducts, isOffline: true));
      }

      // STEP 2: Try fetching latest data from API
      try {
        final latestProducts = await syncProducts();

        emit(ProductLoaded(products: latestProducts, isOffline: false));
      } catch (e) {
        // STEP 3: If API fails, retain cached data
        if (cachedProducts.isEmpty) {
          emit(
            ProductError('No internet connection and no cached data available'),
          );
        }
      }
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  Future<void> _onRefreshProducts(
    RefreshProducts event,
    Emitter<ProductState> emit,
  ) async {
    try {
      final latestProducts = await syncProducts();

      emit(ProductLoaded(products: latestProducts, isOffline: false));
    } catch (e) {
      // Keep the currently displayed products.
      // Don't replace them with an error screen.
      if (state is ProductLoaded) {
        final currentState = state as ProductLoaded;

        emit(ProductLoaded(products: currentState.products, isOffline: true));
      } else {
        emit(ProductError('Unable to refresh products'));
      }
    }
  }
}
