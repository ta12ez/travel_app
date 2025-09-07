import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/trip_detiles/component/hotel_component.dart';
import 'package:travel_app/features/trip_detiles/model/site_detailes_model.dart';

class PlaceCard extends StatelessWidget {
  Hotel place;
   PlaceCard({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          child: Icon(Icons.place,color: mainColor,size: 30,),

          // backgroundImage: NetworkImage(place.),
          radius: 30,
        ),
        SizedBox(width: screenWidth(context)*0.03,),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${place.name}",style: Theme.of(context).textTheme.bodyMedium,),
              Row(
                children: [
                  Text("${place.address}",style: Theme.of(context).textTheme.bodySmall,),
          Spacer(),
                  Text("${place.status}",style: Theme.of(context).textTheme.bodySmall?.copyWith(color: mainColor),),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
