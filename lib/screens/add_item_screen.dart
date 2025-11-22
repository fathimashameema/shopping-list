import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shopping_list/data/categories.dart';
import 'package:shopping_list/models/category.dart';
import 'package:shopping_list/models/grocery_item.dart';
import 'package:shopping_list/widgets/quantity_select_box.dart';
import 'package:http/http.dart' as http;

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
  bool _isLoading = false;

  void _onSaveItem() async {
    if (!_formKey.currentState!.validate() || _selectedCategory == null) {
      return;
    }
    setState(() {
      _isLoading = true;
    });
    final url = Uri.https(
      'shopping-list-5f4ff-default-rtdb.firebaseio.com',
      '/shopping-list.json',
    );

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'category': _selectedCategory!.categories,
          'name': _nameController.text,
          'quantity': qty,
        }),
      );

      log('Status: ${response.statusCode}');
      log('Response: ${response.body}');
      if (response.statusCode >= 400) {
        _formKey.currentState!.reset();
        _nameController.clear();
        setState(() {
          qty = 1;
          _selectedCategory = null;
          _isLoading = false;
        });
        if (!mounted) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to add item, Please try again!')),
        );
      } else {
        final responseData = json.decode(response.body);
        setState(() {
          _isLoading = false;
        });

        if (!mounted) {
          return;
        }
        Navigator.of(context).pop(
          GroceryItem(
            id: responseData['name'],
            category: _selectedCategory!,
            name: _nameController.text,
            quantity: qty,
          ),
        );
      }
    } catch (e) {
      _formKey.currentState!.reset();
      _nameController.clear();
      setState(() {
        qty = 1;
        _selectedCategory = null;
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Something went wrong. Please try again!')),
      );
    }
  }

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
                    onPressed:
                        _isLoading
                            ? null
                            : () {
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
                    onPressed:
                        _isLoading
                            ? null
                            : () {
                              _onSaveItem();
                            },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    child:
                        _isLoading
                            ? SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 1,
                                color: Colors.white,
                              ),
                            )
                            : Text('Submit'),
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
