import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/group_trip_details_screen/group_trip_details.dart';
import 'package:travel_app/features/home_page/controller/home_bloc.dart';
import 'package:travel_app/features/home_page/model/home_group_trip.dart';
import 'package:travel_app/features/home_page/model/site_model.dart';
import 'package:travel_app/features/trip_detiles/trip_detils.dart';

class HomeGroupTripCard extends StatelessWidget {
  HomeGroupTrip trip;
  HomeGroupTripCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {

        navigatTo(context: context, page: GroupTripDetails(id: trip.id!));

      },

      child: Container(
        width: screenWidth(context) * 0.45,
        child: Card(
          elevation: 0.5,
          clipBehavior: Clip.hardEdge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                clipBehavior: Clip.hardEdge,
                height: screenHeight(context) * 0.22,

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(5)),
                ),
                child: Stack(
                  children: [
                    Image.network(
                      trip.imageUrl ?? "",
                      fit: BoxFit.cover,
                      height: screenHeight(context) * 0.25,
                      width: double.infinity,
                    ),
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black.withOpacity(0.5),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                    // اسم المحافظة

                    // أيقونة المفضلة
                    BlocBuilder<HomeBloc, HomeState>(
                      builder: (context, state) {
                        HomeBloc bloc = BlocProvider.of<HomeBloc>(context);

                        return Positioned(
                          top: 0,
                          left: 0,
                          child: IconButton(
                            constraints: BoxConstraints(),
                            padding: EdgeInsets.zero,
                            icon: CircleAvatar(
                              backgroundColor: whitColor,

                              radius: 20,
                              child: Icon(
                                trip.favoriteId == null
                                    ? Icons.favorite_border_outlined
                                    : Icons.favorite,
                                color: Colors.red,
                                size: 20,
                              ),
                            ),
                            onPressed: () {
                              bloc.add(FavoriteGroupTripEvent(id: trip.id!));
                            },
                          ),
                        );
                      },
                    ),
                    if (trip.discountPercentage != null &&
                        trip.discountPercentage != 0)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: mainColor,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(50),
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Column(
                              children: [
                                Text(
                                  "عرض",
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: whitColor),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  "${trip.discountPercentage}%",
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: whitColor),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 5),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Text(
                    "${trip.destinationName}",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        "\$${trip.cost}",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color:
                          trip.discountPercentage != null &&
                              trip.discountPercentage != 0
                              ? Colors.grey
                              : mainColor,
                          decoration: trip.discountPercentage != null && trip.discountPercentage != 0
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,

                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 5),
                    if (trip.discountPercentage != null &&
                        trip.discountPercentage != 0)
                      Expanded(
                        child: Text(
                          "\$${trip.finalPrice}",
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: mainColor),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),


                    const Icon(Icons.star, color: Colors.amber, size: 20),
                    const SizedBox(width: 5),
                    Text(
                      "${trip.averageRating}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
