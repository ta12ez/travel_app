import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/trip_detiles/component/hotel_component.dart';
import 'package:travel_app/features/trip_detiles/component/place_card.dart' ;
import 'package:travel_app/features/trip_detiles/model/site_detailes_model.dart';

class PlaceListComponent extends StatelessWidget {
 List<Hotel>places;
   PlaceListComponent({super.key, required this.places});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: places.length,
      separatorBuilder: (_, __) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0),
          child: Divider(),
        );
      },
      itemBuilder: (context, index) => PlaceCard(place: places[index],),
    );
  }
}
