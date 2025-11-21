import 'package:flutter/material.dart';

import 'package:shopping_list/models/grocery_item.dart';
import 'package:shopping_list/screens/add_item_screen.dart';
import 'package:shopping_list/widgets/grocery_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<GroceryItem> _groceryItems = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping List'),
        actions: [
          IconButton(
            onPressed: () async {
              final item = await Navigator.of(context).push<GroceryItem>(
                MaterialPageRoute(builder: (ctx) => AddItemScreen()),
              );
              if (item == null) {
                return;
              }
              setState(() {
                _groceryItems.add(item);
              });
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body:
          _groceryItems.isEmpty
              ? Center(
                child: Text('No items found in Shopping list.Try adding one!'),
              )
              : ListView.builder(
                itemCount: _groceryItems.length,
                itemBuilder: (context, index) {
                  final item = _groceryItems[index];
                  return Dismissible(
                    background: Container(
                      color: Colors.transparent,
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      alignment: Alignment.centerLeft,
                      child: Icon(Icons.delete, color: Colors.red, size: 25),
                    ),
                    direction: DismissDirection.startToEnd,
                    onDismissed: (direction) {
                      final removedItem = item;
                      setState(() {
                        _groceryItems.remove(item);
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${item.name} delted from the list!'),
                          action: SnackBarAction(
                            label: 'Undo',
                            onPressed: () {
                              setState(() {
                                _groceryItems.add(removedItem);
                              });
                            },
                          ),
                        ),
                      );
                    },
                    key: ValueKey(item.id),
                    child: GroceryList(item: item),
                  );
                },
              ),
    );
  }
}
