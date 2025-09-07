import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';

class FilterButton extends StatelessWidget {
 final String label;
  final bool sel;
    final VoidCallback onTap;
  const FilterButton({super.key, required this.label, required this.sel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        foregroundColor: sel ? Theme.of(context).cardColor: mainColor,
        backgroundColor: sel ? mainColor : Theme.of(context).cardColor,
        side: BorderSide(color: mainColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      child: Text(label, style: const TextStyle(fontSize: 12)),
    );;
  }
}
