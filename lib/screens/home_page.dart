// import 'dart:convert';
// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shopping_list/data/categories.dart';
// import 'package:shopping_list/models/grocery_item.dart';
// import 'package:shopping_list/screens/add_item_screen.dart';
// import 'package:shopping_list/widgets/grocery_list.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   List<GroceryItem> _groceryItems = [];
//   late Future<List<GroceryItem>> loadedItems;
//   // bool _isLoading = true;
//   // String? error;
//   Future<List<GroceryItem>> _loadItems() async {
//     final url = Uri.https(
//       'shopping-list-5f4ff-default-rtdb.firebaseio.com',
//       '/shopping-list.json',
//     );
//     final response = await http.get(url);
//     log(response.statusCode.toString());
//     if (response.statusCode >= 400) {
//       throw Exception('Failed to fetch grocery items.');
//     }
//     if (response.body == 'null') {
//       return [];
//     }
//     final loadedData = json.decode(response.body);

//     final List<GroceryItem> loadedItems = [];
//     for (final item in loadedData.entries.toList()) {
//       final category =
//           categories.entries
//               .firstWhere(
//                 (cat) => cat.value.categories == item.value['category'],
//               )
//               .value;

//       loadedItems.add(
//         GroceryItem(
//           id: item.key,
//           category: category,
//           name: item.value['name'],
//           quantity: item.value['quantity'],
//         ),
//       );
//     }
//     return loadedItems;
//   }

//   @override
//   void initState() {
//     loadedItems = _loadItems();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Shopping List'),
//         actions: [
//           IconButton(
//             onPressed: () async {
//               final data = await Navigator.of(context).push<GroceryItem>(
//                 MaterialPageRoute(builder: (ctx) => AddItemScreen()),
//               );
//               if (data == null) {
//                 return;
//               }
//               setState(() {
//                 _groceryItems.add(data);
//               });
//               _loadItems();
//             },
//             icon: Icon(Icons.add),
//           ),
//         ],
//       ),
//       body: FutureBuilder(
//         future: loadedItems,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           } else if (!snapshot.hasData || snapshot.data == null||snapshot.data!.isEmpty) {
//             return Center(
//               child: Text('No items found in Shopping list.Try adding one!'),
//             );
//           } else if (snapshot.hasError) {
//             Center(child: Text(snapshot.error.toString()));
//           } else {
//             return ListView.builder(
//               itemCount: snapshot.data!.length,
//               itemBuilder: (context, index) {
//                 final item = snapshot.data![index];
//                 return Dismissible(
//                   background: Container(
//                     color: Colors.transparent,
//                     padding: EdgeInsets.symmetric(horizontal: 20),
//                     alignment: Alignment.centerLeft,
//                     child: Icon(Icons.delete, color: Colors.red, size: 25),
//                   ),
//                   direction: DismissDirection.startToEnd,
//                   onDismissed: (direction) async {
//                     final int index = snapshot.data!.indexOf(item);

//                     setState(() {
//                       snapshot.data!.remove(item);
//                     });

//                     final url = Uri.https(
//                       'shopping-list-5f4ff-default-rtdb.firebaseio.com',
//                       '/shopping-list/${item.id}.json',
//                     );
//                     try {
//                       final response = await http.delete(url);
//                       log(response.statusCode.toString());
//                       if (!context.mounted) {
//                         return;
//                       }
//                       if (response.statusCode >= 400) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text(
//                               'Failed to Delete item, Please try again!',
//                             ),
//                           ),
//                         );
//                         setState(() {
//                           snapshot.data!.insert(index, item);
//                         });
//                       } else {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text('${item.name} delted from the list!'),
//                           ),
//                         );
//                       }
//                     } catch (e) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                           content: Text(
//                             'Somethign went wrong. Please try again!',
//                           ),
//                         ),
//                       );
//                       setState(() {
//                         snapshot.data!.insert(index, item);
//                       });
//                     }
//                   },
//                   key: ValueKey(item.id),
//                   child: GroceryList(item: item),
//                 );
//               },
//             );
//           }
//           return Center(child: Text('Something went wrong.Please try again!.'));
//         },
//       ),
//       // error != null
//       //     ? Center(child: Text(error!, style: TextStyle(fontSize: 20)))
//       //     : _isLoading
//       //     ? Center(child: CircularProgressIndicator())
//       //     : _groceryItems.isEmpty
//       //     ? Center(
//       //       child: Text('No items found in Shopping list.Try adding one!'),
//       //     )
//       //     : ListView.builder(
//       //       itemCount: _groceryItems.length,
//       //       itemBuilder: (context, index) {
//       //         final item = _groceryItems[index];
//       //         return Dismissible(
//       //           background: Container(
//       //             color: Colors.transparent,
//       //             padding: EdgeInsets.symmetric(horizontal: 20),
//       //             alignment: Alignment.centerLeft,
//       //             child: Icon(Icons.delete, color: Colors.red, size: 25),
//       //           ),
//       //           direction: DismissDirection.startToEnd,
//       //           onDismissed: (direction) async {
//       //             final int index = _groceryItems.indexOf(item);

//       //             setState(() {
//       //               _groceryItems.remove(item);
//       //             });

//       //             final url = Uri.https(
//       //               'shopping-list-5f4ff-default-rtdb.firebaseio.com',
//       //               '/shopping-list/${item.id}.json',
//       //             );
//       //             try {
//       //               final response = await http.delete(url);
//       //               log(response.statusCode.toString());
//       //               if (!context.mounted) {
//       //                 return;
//       //               }
//       //               if (response.statusCode >= 400) {
//       //                 ScaffoldMessenger.of(context).showSnackBar(
//       //                   SnackBar(
//       //                     content: Text(
//       //                       'Failed to Delete item, Please try again!',
//       //                     ),
//       //                   ),
//       //                 );
//       //                 setState(() {
//       //                   _groceryItems.insert(index, item);
//       //                 });
//       //               } else {
//       //                 ScaffoldMessenger.of(context).showSnackBar(
//       //                   SnackBar(
//       //                     content: Text(
//       //                       '${item.name} delted from the list!',
//       //                     ),
//       //                   ),
//       //                 );
//       //               }
//       //             } catch (e) {
//       //               ScaffoldMessenger.of(context).showSnackBar(
//       //                 SnackBar(
//       //                   content: Text(
//       //                     'Somethign went wrong. Please try again!',
//       //                   ),
//       //                 ),
//       //               );
//       //               setState(() {
//       //                 _groceryItems.insert(index, item);
//       //               });
//       //             }
//       //           },
//       //           key: ValueKey(item.id),
//       //           child: GroceryList(item: item),
//       //         );
//       //       },
//       //     ),
//     );
//   }
// }
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shopping_list/data/categories.dart';
import 'package:shopping_list/models/grocery_item.dart';
import 'package:shopping_list/screens/add_item_screen.dart';
import 'package:shopping_list/widgets/grocery_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<GroceryItem> _groceryItems = [];
  bool _isLoading = true;
  String? error;
  void _loadItems() async {
    final url = Uri.https(
      'shopping-list-5f4ff-default-rtdb.firebaseio.com',
      '/shopping-list.json',
    );
    final response = await http.get(url);
    log(response.statusCode.toString());
    if (response.statusCode >= 400) {
      setState(() {
        error = ' Failed to fetch data. Try again later';
      });
    }
    if (response.body == 'null') {
      setState(() {
        _groceryItems = [];
        _isLoading = false;
      });
      return;
    }
    final loadedData = json.decode(response.body);

    final List<GroceryItem> loadedItems = [];
    for (final item in loadedData.entries.toList()) {
      final category =
          categories.entries
              .firstWhere(
                (cat) => cat.value.categories == item.value['category'],
              )
              .value;

      loadedItems.add(
        GroceryItem(
          id: item.key,
          category: category,
          name: item.value['name'],
          quantity: item.value['quantity'],
        ),
      );
    }
    setState(() {
      _groceryItems = loadedItems;
      _isLoading = false;
    });
  }

  @override
  void initState() {
    _loadItems();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping List'),
        actions: [
          IconButton(
            onPressed: () async {
              final data = await Navigator.of(context).push<GroceryItem>(
                MaterialPageRoute(builder: (ctx) => AddItemScreen()),
              );
              if (data == null) {
                return;
              }
              setState(() {
                _groceryItems.add(data);
              });
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body:
          error != null
              ? Center(child: Text(error!, style: TextStyle(fontSize: 20)))
              : _isLoading
              ? Center(child: CircularProgressIndicator())
              : _groceryItems.isEmpty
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
                    onDismissed: (direction) async {
                      final url = Uri.https(
                        'shopping-list-5f4ff-default-rtdb.firebaseio.com',
                        '/shopping-list/${item.id}.json',
                      );
                      final response = await http.delete(url);
                      log(response.statusCode.toString());
                      setState(() {
                        _groceryItems.remove(item);
                      });
                      if (!context.mounted) {
                        return;
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${item.name} deleted from the list!'),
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
