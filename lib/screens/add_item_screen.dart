import 'package:flutter/material.dart';
import 'package:shopping_list/data/categories.dart';
import 'package:shopping_list/models/category.dart';
import 'package:shopping_list/models/grocery_item.dart';
import 'package:shopping_list/widgets/quantity_select_box.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  int qty = 1;
  Category? _selectedCategory;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add a new item')),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 25.0, horizontal: 40),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                textBaseline: TextBaseline.alphabetic,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _nameController,
                      autovalidateMode: AutovalidateMode.onUserInteraction,

                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter item name';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        label: Text('Item name'),
                        prefixIcon: Icon(Icons.local_grocery_store),
                      ),
                    ),
                  ),
                  SizedBox(width: 30),
                  QuantitySelectorBox(
                    quantity: qty,
                    onQtyChanged: (value) {
                      setState(() => qty = value);
                    },
                  ),
                ],
              ),
              SizedBox(height: 25),
              DropdownButtonFormField<Category>(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                value: _selectedCategory,
                decoration: InputDecoration(
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                  ),
                ),

                validator: (value) {
                  if (value == null) {
                    return 'Select Category';
                  }
                  return null;
                },
                hint: Text('Select Category'),
                items: [
                  for (final category in categories.entries)
                    DropdownMenuItem(
                      value: category.value,
                      child: Row(
                        children: [
                          Icon(
                            category.value.icon,
                            color: category.value.color,
                          ),
                          SizedBox(width: 15),
                          Text(category.value.categories),
                        ],
                      ),
                    ),
                ],
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _formKey.currentState!.reset();
                      _nameController.clear();
                      setState(() {
                        qty = 1;
                        _selectedCategory = null;
                      });
                    },

                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Reset'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (!_formKey.currentState!.validate() ||
                          _selectedCategory == null) {
                        return;
                      }
                      final GroceryItem groceryItem = GroceryItem(
                        id: DateTime.now().toString(),
                        category: _selectedCategory!,
                        name: _nameController.text,
                        quantity: qty,
                      );
                      Navigator.of(context).pop(groceryItem);
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Submit'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
