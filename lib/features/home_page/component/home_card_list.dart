import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/home_page/component/home_card_component.dart';
import 'package:travel_app/features/home_page/model/site_model.dart';

class HomeCardList extends StatelessWidget {
List<SiteModel> sites;
   HomeCardList({super.key, required this.sites});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: screenHeight(context) * 0.36,
      child: AnimationLimiter(
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: sites.length,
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
                    child: HomeCardComponent(
                    site: sites[index],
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
