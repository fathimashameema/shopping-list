import 'package:flutter/material.dart';

enum Categories {
  vegetables,
  fruit,
  meat,
  dairy,
  carbs,
  sweets,
  spices,
  convenience,
  hygiene,
  other,
}

class Category {
  final String categories;
  final Color color;
  final IconData icon;

  const Category(this.categories, this.icon, [this.color = Colors.blue]);
}
