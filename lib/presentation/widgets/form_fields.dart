
import 'package:ecommerce_app/presentation/cubit/category_cubit/category_cubit.dart';
import 'package:ecommerce_app/presentation/cubit/category_cubit/category_state.dart';
import 'package:ecommerce_app/presentation/widgets/description_field.dart';
import 'package:ecommerce_app/presentation/widgets/image_upload_field.dart';
import 'package:ecommerce_app/presentation/widgets/price_field.dart';
import 'package:ecommerce_app/presentation/widgets/title_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'category_dropdown.dart';

// class FormFields extends StatelessWidget {
//   final TextEditingController titleController;
//   final TextEditingController priceController;
//   final TextEditingController descriptionController;
//   final TextEditingController imageController;

//   final int? selectedCategoryId;
//   final ValueChanged<int?> onCategoryChanged;

//   FormFields({
//     super.key,
//     required this.titleController,
//     required this.priceController,
//     required this.descriptionController,
//     required this.imageController,
//     required this.selectedCategoryId,
//     required this.onCategoryChanged,
//   });
  
//   final ValueNotifier<bool> _isUploading = ValueNotifier(false);

// Future<void> pickAndUploadImage(TextEditingController controller) async {
//   final picker = ImagePicker();
//   final pickedFile = await picker.pickImage(source: ImageSource.gallery);
//   if (pickedFile == null) return;

//   final file = File(pickedFile.path);

//   try {
//     controller.text = ''; 
    
//     final imageUrl = await serviceLocator<ProductRepository>().uploadImage(file);
    
//     controller.text = imageUrl;

//     print(' Uploaded Image URL: $imageUrl');
//   } catch (e) {
//     print(' Failed to upload: $e');
//   }
// }


//   bool _hasDangerousChars(String input) {
//     final pattern = RegExp(r'''[<>"']|(@|#|\(\))''');
//     return pattern.hasMatch(input);
//   }

//   bool _isValidUrl(String input) {
//     final urlPattern = RegExp(
//       r'^(https?:\/\/)?' 
//       r'([\da-z\.-]+)\.([a-z\.]{2,6})'
//       r'([\/\w \.-]*)*\/?$' 
//     );
//     return urlPattern.hasMatch(input);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
       
//         TextFormField(
//           controller: titleController,
//           decoration: const InputDecoration(labelText: 'Title'),
//           validator: (val) {
//             if (val == null || val.isEmpty) return 'Required';
//             if (val.length < 3) return 'Title too short';
//             if (val.length > 50) return 'Title too long';
//             if (_hasDangerousChars(val)) return 'Contains invalid characters';
//             return null;
//           },
//         ),
//         const SizedBox(height: 16),

        
//       TextFormField(
//   controller: priceController,
//   decoration: const InputDecoration(labelText: 'Price'),
//   keyboardType: TextInputType.number,

//   validator: (val) {
//     if (val == null || val.isEmpty) return 'Required';
//     final parsed = int.tryParse(val);
//     if (parsed == null) return 'Enter valid integer price';
//     if (parsed < 0) return 'Price must be positive';
//     if (parsed > 1000000) return 'Price too large';
//      if (_hasDangerousChars(val)) return 'Contains invalid characters';
//     return null;
//   },
// ),

//         const SizedBox(height: 16),
//         TextFormField(
//           controller: descriptionController,
//           decoration: const InputDecoration(labelText: 'Description'),
//           validator: (val) {
//             if (val == null || val.isEmpty) return 'Required';
//             if (val.length < 10) return 'Description too short';
//             if (_hasDangerousChars(val)) return 'Contains invalid characters';
//             return null;
//           },
//         ),
//         const SizedBox(height: 16),

//        Row(
//   children: [
//     Expanded(
//       child: 
//         TextFormField(
//           controller: imageController,
//           decoration: const InputDecoration(labelText: 'Image URL'),
//           validator: (val) {
//             if (val == null || val.isEmpty) return 'Required';
//             if (!_isValidUrl(val)) return 'Enter a valid URL';
//             if (_hasDangerousChars(val)) return 'Contains invalid characters';
//             return null;
//           },
//         ),
//     ),
//         ValueListenableBuilder<bool>(
//       valueListenable: _isUploading,
//       builder: (context, isLoading, child) {
//         if (isLoading) {
//           return const Padding(
//             padding: EdgeInsets.symmetric(horizontal: 12.0),
//             child: SizedBox(
//               height: 24,
//               width: 24,
//               child: CircularProgressIndicator(strokeWidth: 2),
//             ),
//           );
//         }
//         return IconButton(
//           icon: const Icon(Icons.image_search),
//           onPressed: () async {
//             final picker = ImagePicker();
//             final pickedFile = await picker.pickImage(source: ImageSource.gallery);
//             if (pickedFile == null) return;

//             final file = File(pickedFile.path);
//             _isUploading.value = true;
//             try {
//               final imageUrl = await serviceLocator<ProductRepository>().uploadImage(file);
//               imageController.text = imageUrl;
//               print(' Uploaded Image URL: $imageUrl');
//             } catch (e) {
//               print(' Failed to upload image: $e');
//             } finally {
//               _isUploading.value = false;
//             }
//           },
//         );
//       },
//     ),
//   ],
// ),
//          const SizedBox(height: 16),

//         BlocBuilder<CategoryCubit, CategoryState>(
//           builder: (context, state) {
//             if (state is CategoryLoading) {
//               return const CircularProgressIndicator();
//             } else if (state is CategoryError) {
//               return Text(state.message);
//             } else if (state is CategorySuccess) {
//               return CategoryDropdown(
//                 categories: state.categories,
//                 initialCategoryId: selectedCategoryId,
//                 onChanged: onCategoryChanged,
//               );
//             } else {
//               return const SizedBox();
//             }
//           },
//         ),
//       ],
//     );
//   }
// }
class FormFields extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController priceController;
  final TextEditingController descriptionController;
  final TextEditingController imageController;

  final int? selectedCategoryId;
  final ValueChanged<int?> onCategoryChanged;

  FormFields({
    super.key,
    required this.titleController,
    required this.priceController,
    required this.descriptionController,
    required this.imageController,
    required this.selectedCategoryId,
    required this.onCategoryChanged,
  });

  final ValueNotifier<bool> _isUploading = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleField(controller: titleController),
        const SizedBox(height: 16),
        PriceField(controller: priceController),
        const SizedBox(height: 16),
        DescriptionField(controller: descriptionController),
        const SizedBox(height: 16),
        ImageUploadField(
          controller: imageController,
          isUploading: _isUploading,
        ),
        const SizedBox(height: 16),
        BlocBuilder<CategoryCubit, CategoryState>(
          builder: (context, state) {
            if (state is CategoryLoading) {
              return const CircularProgressIndicator();
            } else if (state is CategoryError) {
              return Text(state.message);
            } else if (state is CategorySuccess) {
              return CategoryDropdown(
                categories: state.categories,
                initialCategoryId: selectedCategoryId,
                onChanged: onCategoryChanged,
              );
            } else {
              return const SizedBox();
            }
          },
        ),
      ],
    );
  }
}
