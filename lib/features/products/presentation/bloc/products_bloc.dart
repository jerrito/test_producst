import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:test_shop/features/products/data/repositories/product_repository.dart';
import 'package:test_shop/features/products/domain/entities/product.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final ProductRepositoryImplementation productRepositoryImplementation;
  ProductsBloc(this.productRepositoryImplementation)
    : super(ProductsInitial()) {
    on<ProductsEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ProductFetchEvent>((event, emit) async {
      emit(ProductLoading());
      final response = await productRepositoryImplementation.getProducts();

      emit(
        response.fold(
          (success) => ProductLoaded(products: success),
          (error) => ProductError(error),
        ),
      );
    });
  }
}
