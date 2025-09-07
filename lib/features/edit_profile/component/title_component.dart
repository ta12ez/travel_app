import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';

class TitleComponent extends StatelessWidget {
  final String title;
  const TitleComponent({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Text(title,style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),),
    );
  }
}
