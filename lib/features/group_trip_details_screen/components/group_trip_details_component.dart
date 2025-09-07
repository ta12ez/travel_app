import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';

class GroupTripDetailsComponent extends StatelessWidget {
  final String title;
  final String rate;
  final String pricePerPerson;
 final String discription;
 final double? discount;
 final String cost;
  const GroupTripDetailsComponent({super.key, required this.title, required this.rate, required this.pricePerPerson, required this.discription,required this.discount,required this.cost});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: mainColor)),
            const Spacer(),
            const Icon(Icons.star, color: Colors.amber, size: 20),
            const SizedBox(width: 4),
            Text("$rate", style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        const SizedBox(height: 8),
        if(discount!=0&&discount!=null)
        Container(
          decoration: BoxDecoration(
            color: mainColor,
            borderRadius: BorderRadius.circular(40),
          ),
          padding: EdgeInsets.all(10),
          child: Text("${discount}%",  style: Theme.of(context).textTheme.bodyMedium?.copyWith( color: whitColor)),
        ),
        if(discount!=0&&discount!=null)
        const SizedBox(height: 8),


        Row(
          children: [
            const Icon(Icons.monetization_on_outlined, color: mainColor, size: 20),
            const SizedBox(width: 4),
            Text(
              "${cost}ل.س",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color:
                discount != null &&
                   discount != 0
                    ? Colors.grey
                    : mainColor,
                decoration: discount != null && discount != 0
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
            SizedBox(width: 5),
            if (discount != null &&
                discount != 0)
              Text(
                "${pricePerPerson}ل.س",
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: mainColor),
              ),

        const SizedBox(height: 12),
]
    ),
        Text(
           discription,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.5),
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }
}
