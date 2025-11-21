import 'package:flutter/material.dart';

class QuantitySelectorBox extends StatelessWidget {
  final int quantity;
  final void Function(int) onQtyChanged;

  const QuantitySelectorBox({
    super.key,
    required this.quantity,
    required this.onQtyChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () {
              if (quantity > 1) {
                onQtyChanged(quantity - 1);
              }
            },
            child: Icon(Icons.remove, size: 20),
          ),
          SizedBox(width: 12),
          Text(quantity.toString(), style: TextStyle(fontSize: 18)),
          SizedBox(width: 12),
          GestureDetector(
            onTap: () => onQtyChanged(quantity + 1),
            child: Icon(Icons.add, size: 20),
          ),
        ],
      ),
    );
  }
}
