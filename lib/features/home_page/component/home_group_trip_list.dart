import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/home_page/component/home_card_component.dart';
import 'package:travel_app/features/home_page/component/home_group_Trip_card.dart';
import 'package:travel_app/features/home_page/model/home_group_trip.dart';
import 'package:travel_app/features/home_page/model/site_model.dart';

class HomeGroupTripList extends StatelessWidget {
  List<HomeGroupTrip> trip;
  HomeGroupTripList({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: screenHeight(context) * 0.36,
      child: AnimationLimiter(
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: trip.length,
          separatorBuilder: (context, index) => SizedBox(width: 5),
          itemBuilder: (context, index) {
            return AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 500),
              child: SlideAnimation(
                horizontalOffset: 50.0,
                curve: Curves.fastOutSlowIn,
                child: FadeInAnimation(
                  child: ScaleAnimation(
                    child: HomeGroupTripCard(
                      trip: trip[index],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
