import "dart:convert";

import 'package:test_shop/features/products/data/models/product_model.dart';
import "package:http/http.dart" as http;
import "package:data_connection_checker_nulls/data_connection_checker_nulls.dart";

abstract class ProductsRemoteDS {
  Future<List<ProductModel>> getProducts();
}

class ProductsRemoteDSImplentation implements ProductsRemoteDS {
  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      DataConnectionChecker connectionChecker = DataConnectionChecker();
      await connectionChecker.hasConnection;
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products'),
      );
      // List<ProductModel>
      if (response.statusCode == 200) {
        final decodedResponse = jsonDecode(response.body);
        print(decodedResponse);
        final product = (decodedResponse["products"] as List)
            .map<ProductModel>((e) => ProductModel.fromJson(e))
            .toList();
        return product;
      }
      return [];
    } catch (e) {
      print(e.toString());
      throw Exception(e);
    }
  }
}
