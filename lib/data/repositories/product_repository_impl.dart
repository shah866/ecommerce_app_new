import 'dart:io';

import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/errors/custom_exception.dart';
import 'package:ecommerce_app/core/services/api_service.dart';
import 'package:ecommerce_app/domain/entities/product_entity.dart';
import 'package:ecommerce_app/domain/repositories/product_repository.dart';
import '../models/product.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ApiService _apiService;

  ProductRepositoryImpl(this._apiService); 

  @override
  Future<List<ProductEntity>> getAllProducts() async {
    print(' Repository: Fetching all products...');
    final response = await _apiService.get('products');
    print(' Repository: Received ${response.data.length} products.');
    
    return (response.data as List)
        .map((json) => Product.fromJson(json).toEntity())
        .toList();
  }

  @override
  Future<ProductEntity> getProductById(int id) async {
    print(' Repository: Fetching product by ID: $id');
    final res = await _apiService.get('products/$id');
    print(' Repository: Product data received: ${res.data}');
    
    return Product.fromJson(res.data).toEntity();
  }

  @override
  Future<ProductEntity> addProduct(ProductEntity product) async {
    print(' Repository: Adding product: ${product.title}');
    final response = await _apiService.post(
      'products',
      data: Product.fromEntity(product).toJson(),
    );
    print('Repository: Product added successfully: ${response.data}');
    
    return Product.fromJson(response.data).toEntity();
  }

  @override
  Future<ProductEntity> updateProduct(int id, Map<String, dynamic> updates) async {
    print('Repository: Updating product ID $id with data: $updates');
    final response = await _apiService.put('products/$id', data: updates);
    print(' Repository: Product updated: ${response.data}');
    
    return Product.fromJson(response.data).toEntity();
  }

  @override
  Future<void> deleteProduct(int id) async {
    print(' Repository: Deleting product with ID: $id');
    await _apiService.delete('products/$id');
    print('Repository: Product deleted successfully.');
  }
  
  @override
Future<String> uploadImage(File imageFile) async {
  print('Repository: Uploading image: ${imageFile.path}');

  final formData = FormData.fromMap({
    'file': await MultipartFile.fromFile(imageFile.path),
  });

 
    final response = await _apiService.post(
      'files/upload',
      data: formData,
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final imageUrl = response.data['location'];
      print('Repository: Image uploaded successfully: $imageUrl');
      return imageUrl;
    } else {
      print('Repository: Upload failed with status: ${response.statusCode}');
      throw CustomeExecption('Image upload failed with status: ${response.statusCode}');
    }
  } 
}


