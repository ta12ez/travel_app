import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';

class TextButtonComponent extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color color;
  const TextButtonComponent({super.key, required this.onPressed, required this.text,this.color = mainColor});

  @override
  Widget build(BuildContext context) {
    return TextButton(

      onPressed: onPressed,
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: color),
      ),
    );
  }
}
