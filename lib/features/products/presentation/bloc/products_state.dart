// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'products_bloc.dart';

abstract class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object> get props => [];
}

class ProductsInitial extends ProductsState {}

class ProductLoading extends ProductsState {}

class ProductLoaded extends ProductsState {
  final List<Product> products;
  const ProductLoaded({required this.products});
}

class ProductError extends ProductsState {
  final String errorMessage;

  const ProductError(this.errorMessage);
}
