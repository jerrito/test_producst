import 'package:dartz/dartz.dart';
import 'package:test_shop/features/products/data/datasources/remotes_ds.dart';
import 'package:test_shop/features/products/data/models/product_model.dart';

abstract class ProductRepository {
  Future<Either<List<ProductModel>, String>> getProducts();
}

class ProductRepositoryImplementation implements ProductRepository {
  final ProductsRemoteDSImplentation remoteDSImplentation;

  ProductRepositoryImplementation({required this.remoteDSImplentation});
  @override
  Future<Either<List<ProductModel>, String>> getProducts() async {
    try {
      final response = await remoteDSImplentation.getProducts();
      return Left(response);
    } catch (e) {
      return Right(e.toString());
    }
  }
}
