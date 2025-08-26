import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String title, description, category;
  final List<dynamic> image;
  final int id, stock;
  final num price, rating, discountPercentage;

  const Product({
    required this.title,
    required this.description,
    required this.category,
    required this.image,
    required this.id,
    required this.stock,
    required this.price,
    required this.rating,
    required this.discountPercentage,
  });

  @override
  List<Object?> get props => [
    title,
    description,
    category,
    id,
    stock,
    price,
    rating,
    discountPercentage,
  ];
}
