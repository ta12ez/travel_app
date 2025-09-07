import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:travel_app/features/home_page/component/show_more_card.dart' show ShowMoreCard;
import 'package:travel_app/features/home_page/component/show_more_group_trip_card.dart';
import 'package:travel_app/features/home_page/model/home_group_trip.dart';
import 'package:travel_app/features/home_page/model/site_model.dart';

class ShowMoreGroupTripList extends StatelessWidget {
  List<HomeGroupTrip>trip;

  ShowMoreGroupTripList({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AnimationLimiter(
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          itemCount: trip.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {

            return AnimationConfiguration.staggeredList(
              position: index,
              delay: const Duration(milliseconds: 200),
              child: SlideAnimation(
                duration: const Duration(milliseconds: 600),
                horizontalOffset: 50.0,
                child: FadeInAnimation(
                  duration: const Duration(milliseconds: 600),
                  child: ShowMoreGroupTripCard(trip: trip[index],),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
//ListView.separated(
//         physics: BouncingScrollPhysics(),
//         itemBuilder: (context, index) => ShowMoreCard(onTap:  onTap, image: 'assets/images/test1.jpg', name: 'دمشق',),
//         separatorBuilder: (context, index) => SizedBox(height: 5),
//         itemCount: 10,
//       ),