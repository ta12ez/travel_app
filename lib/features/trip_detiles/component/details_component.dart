import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';

class DetailsComponent extends StatelessWidget {
  final String title;
  final String rate;
 // final String oldPrice;
//  final dynamic discount;
 // final String pricePerPerson;
 final String discription;
  const DetailsComponent({super.key, required this.title, required this.rate, required this.discription});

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

        // Row(
        //   children: [
        //     const Icon(Icons.monetization_on_outlined, color: mainColor, size: 20),
        //     const SizedBox(width: 4),
        //
        //     Text(
        //         "$oldPrice",
        //         style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500,color:discount!=null&&discount!=0?Colors.grey:mainColor ,),
        //       ),
        //       const SizedBox(width: 4),
        //     if(discount!=null&&discount!=0)
        //       Text(
        //       "$pricePerPerson",
        //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500,color: mainColor),
        //     ),
        //     const SizedBox(width: 4),
        //
        //     Text(
        //       "s.p",
        //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
        //     ),
        //     if(discount!=null&&discount!=0)
        //     Spacer(),
        //     if(discount!=null&&discount!=0)
        //
        //       Container(
        //         padding: EdgeInsets.symmetric(vertical: 5,horizontal: 10),
        //         decoration: BoxDecoration(
        //           color: mainColor,
        //           borderRadius: BorderRadius.circular(40)
        //         ),
        //         child: Text(
        //         "$discount%",
        //         style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500,color: Colors.white),
        //                     ),
        //       ),
        //   ],
        // ),
        const SizedBox(height: 12),


        Text(
           discription,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.5),
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }
}
