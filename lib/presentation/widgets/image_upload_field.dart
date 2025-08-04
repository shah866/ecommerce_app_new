import 'dart:io';

import 'package:ecommerce_app/core/dependency_injuction/injection_container.dart';
import 'package:ecommerce_app/domain/repositories/product_repository.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageUploadField extends StatelessWidget {
  final TextEditingController controller;
  final ValueNotifier<bool> isUploading;

  const ImageUploadField({
    super.key,
    required this.controller,
    required this.isUploading,
  });

  bool _isValidUrl(String input) {
    final urlPattern = RegExp(r'^(https?:\/\/)?([\da-z\.-]+)\.([a-z\.]{2,6})([\/\w \.-]*)*\/?$');
    return urlPattern.hasMatch(input);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: controller,
            decoration: const InputDecoration(labelText: 'Image URL'),
            validator: (val) {
              if (val == null || val.isEmpty) return 'Required';
              if (!_isValidUrl(val)) return 'Enter a valid URL';
              final pattern = RegExp(r'''[<>"']|(@|#|\(\))''');
              if (pattern.hasMatch(val)) return 'Contains invalid characters';
              return null;
            },
          ),
        ),
        ValueListenableBuilder<bool>(
          valueListenable: isUploading,
          builder: (context, isLoading, child) {
            if (isLoading) {
              return const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.0),
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              );
            }
            return IconButton(
              icon: const Icon(Icons.image_search),
              onPressed: () async {
                final picker = ImagePicker();
                final pickedFile = await picker.pickImage(source: ImageSource.gallery);
                if (pickedFile == null) return;

                final file = File(pickedFile.path);
                isUploading.value = true;
                try {
                  final imageUrl = await serviceLocator<ProductRepository>().uploadImage(file);
                  controller.text = imageUrl;
                } catch (e) {
                  print('Failed to upload image: $e');
                } finally {
                  isUploading.value = false;
                }
              },
            );
          },
        ),
      ],
    );
  }
}
