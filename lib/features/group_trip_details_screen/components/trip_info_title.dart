import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';

class TripInfoTitle extends StatelessWidget {
 final String title;
 final String value;
 final IconData icon;
  const TripInfoTitle({super.key, required this.title, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon,color: mainColor,size: 20,),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          Text(value, style: Theme.of(context).textTheme.bodySmall,)
        ],
      ),
    );
  }
}
