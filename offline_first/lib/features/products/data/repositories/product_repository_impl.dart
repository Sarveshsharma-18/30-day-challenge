import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

import '../datasources/product_local_datasource.dart';
import '../datasources/product_remote_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource local;
  final ProductRemoteDataSource remote;

  ProductRepositoryImpl({required this.local, required this.remote});

  @override
  Future<List<Product>> getCachedProducts() async {
    return await local.getProducts();
  }

  @override
  Future<List<Product>> syncProducts() async {
    final remoteProducts = await remote.getProducts();

    await local.cacheProducts(remoteProducts);

    return remoteProducts;
  }
}
