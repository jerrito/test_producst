import 'package:test_shop/features/products/domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.title,
    required super.description,
    required super.category,
    required super.id,
    required super.stock,
    required super.price,
    required super.rating,
    required super.discountPercentage,
    required super.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    title: json["title"],
    description: json["description"],
    category: json["category"],
    id: json["id"],
    stock: json["stock"],
    price: json["price"],
    rating: json["rating"],
    discountPercentage: json["discountPercentage"],
    image: json["images"],
  );
}
