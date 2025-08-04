import 'package:ecommerce_app/core/dependency_injuction/injection_container.dart';
import 'package:ecommerce_app/domain/entities/product_entity.dart';
import 'package:ecommerce_app/domain/repositories/product_repository.dart';
import 'package:ecommerce_app/presentation/cubit/edit_add_cubit/edit_add_product_cubit.dart';
import 'package:ecommerce_app/presentation/cubit/edit_add_cubit/edit_add_product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/product.dart';
import '../widgets/product_form.dart';

class EditProductPage extends StatelessWidget {
  final ProductEntity product;

  const EditProductPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => EditAddProductCubit(
            productRepository: serviceLocator<ProductRepository>(),
          ),
      child: BlocConsumer<EditAddProductCubit, EditAddProductState>(
        listener: (context, state) {
          if (state is EditAddProductSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Product updated successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context, true);
          } else if (state is EditAddProductError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text(
                "Edit Product",
                style: TextStyle(color: Colors.white),
              ),
              iconTheme: const IconThemeData(color: Colors.white),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  print('Back button pressed');
                  Navigator.pop(context);
                },
              ),
              backgroundColor: const Color(0xFF36618E),
            ),
            body: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ProductForm(
                    initialProduct: product,
                    onSubmit: (updatedProduct) {
                      context.read<EditAddProductCubit>().updateProduct(
                        updatedProduct.id!,
                        Product.fromEntity(updatedProduct).toJson(),
                      );
                    },
                  ),
                ),
                if (state is EditAddProductLoading)
                  Container(
                    color: Colors.black.withOpacity(0.5),
                    child: const Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
