import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';

class Details extends StatelessWidget {
 final String title;
 final String description;

  const Details({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(title,style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),),
          ],
        ),
        SizedBox(height: 15,),
        Text(description,style: Theme.of(context).textTheme.bodySmall,),

      ],
    );
  }
}
