import 'package:flutter/material.dart';
import 'package:travel_app/features/trip_detiles/component/activity_card_component.dart';
import 'package:travel_app/features/trip_detiles/model/site_detailes_model.dart';

class ActivityList extends StatelessWidget {
  List<Activity>activities;
  ActivityList({super.key,required this.activities});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: activities.length,
      separatorBuilder: (_, __) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0),
          child: Divider(),
        );
      },
      itemBuilder: (context, index) => ActivityCardComponent(activity: activities[index],),
    );;
  }
}
