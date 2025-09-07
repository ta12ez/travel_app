import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:travel_app/core/component/no_data_component.dart';
import 'package:travel_app/core/component/shimmer_component.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/home_page/component/city_card.dart';
import 'package:travel_app/features/trip_detiles/component/offers_card.dart';
import 'package:travel_app/features/trip_detiles/controller/trip_detils_bloc.dart';

class OffersList extends StatelessWidget {
  final bool isCountry;
  final void Function()? onTap;

  const OffersList({super.key, required this.isCountry, this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TripDetilsBloc, TripDetilsState>(
      //  buildWhen: (previous,current)=>current is GetLatestSiteWithOffersErorrState||current is GetLatestSiteWithOffersLoadingState||current is GetLatestSiteWithOffersSuccessState||current is FavoriteErorrState||current is FavoriteSuccessState||current is FavoriteLoadingState,
    builder: (context, state) {
    TripDetilsBloc bloc = BlocProvider.of<TripDetilsBloc>(context);
    if(state is GetDetailesSiteLoadingState){
    return ShimmerComponent(
    height: screenHeight(context) * 0.36,
    width: screenWidth(context) * 0.45,
    scrollDirection: Axis.horizontal,
    borderRadius: BorderRadius.all(Radius.circular(16)),
    );
    }
    else if(bloc.trips!=null&&bloc.trips!.isNotEmpty)
      {
        return SizedBox(
          height: screenHeight(context) * 0.36,
          child: AnimationLimiter(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: bloc.trips!.length,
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
                        child: OffersCard(
                          site: bloc.trips![index],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );}
    else{
      return NoDataComponent();
    }

      },
    );
  }
}
