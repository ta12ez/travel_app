import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/trip_detiles/model/site_detailes_model.dart';

class ActivityCardComponent extends StatelessWidget {
  Activity activity;

   ActivityCardComponent({super.key,required this.activity});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 30,
          child: Icon(Icons.local_activity_outlined,color: mainColor,size: 30,),
        ),
        SizedBox(width: screenWidth(context)*0.03,),
        Text("${activity.name}",style: Theme.of(context).textTheme.bodyMedium,),
      ],
    );
  }
}
