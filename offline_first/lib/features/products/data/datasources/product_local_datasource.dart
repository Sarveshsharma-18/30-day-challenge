import 'package:sqflite/sqflite.dart';

import '../../../../core/database/app_database.dart';
import '../models/product_model.dart';

class ProductLocalDataSource {
  final AppDatabase appDatabase;

  ProductLocalDataSource(this.appDatabase);

  Future<List<ProductModel>> getProducts() async {
    final db = await appDatabase.database;

    final result = await db.query('products');

    return result.map((e) => ProductModel.fromMap(e)).toList();
  }

  Future<void> cacheProducts(List<ProductModel> products) async {
    final db = await appDatabase.database;

    final batch = db.batch();

    for (final product in products) {
      batch.insert(
        'products',
        product.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
  }
}
