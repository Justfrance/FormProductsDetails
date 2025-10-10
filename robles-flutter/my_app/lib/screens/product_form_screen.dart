import 'package:flutter/material.dart';
import '../models/product_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';
import '../widgets/category_radio_group.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _serialController = TextEditingController();
  final _priceController = TextEditingController();

  String _selectedCategory = "Electronics";

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final product = ProductData.fromControllers(
        nameCtrl: _nameController,
        serialCtrl: _serialController,
        priceCtrl: _priceController,
        category: _selectedCategory,
      );

      showDialog(
        context: context,
        builder: (_) => ResultDialog(data: product.toMap()),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _serialController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Product Registration")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextFormField(
                controller: _nameController,
                label: "Product Name",
                validator: (val) =>
                val!.isEmpty ? "Enter product name" : null,
              ),
              CustomTextFormField(
                controller: _serialController,
                label: "Serial Number",
                validator: (val) =>
                val!.isEmpty ? "Enter serial number" : null,
              ),
              CustomTextFormField(
                controller: _priceController,
                label: "Price",
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.isEmpty) return "Enter price";
                  final price = double.tryParse(val);
                  if (price == null || price <= 0) {
                    return "Enter a valid positive price";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              CategoryRadioGroup(
                selectedCategory: _selectedCategory,
                onChanged: (val) {
                  setState(() => _selectedCategory = val!);
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}