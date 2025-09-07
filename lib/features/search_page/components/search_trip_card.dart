import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/search_page/controller/search_bloc.dart';
import 'package:travel_app/features/search_page/model/search_trip_model.dart';
import 'package:travel_app/features/trip_detiles/trip_detils.dart';

class SearchTripCard extends StatelessWidget {
  SearchTripModel site;
  SearchTripCard({super.key, required this.site});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {

        navigatTo(context: context, page: TripDetails(id: site.id!));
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
                      site.imageUrl ?? "",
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

                    BlocBuilder<SearchBloc, SearchState>(
                      builder: (context, state) {
                        SearchBloc bloc = BlocProvider.of<SearchBloc>(context);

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
                                site.favoriteId == null
                                    ? Icons.favorite_border_outlined
                                    : Icons.favorite,
                                color: Colors.red,
                                size: 20,
                              ),
                            ),
                            onPressed: () {
                              bloc.add(FavoriteSiteEvent(id: site.id!));
                            },
                          ),
                        );
                      },
                    ),

                  ],
                ),
              ),
              SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text("${site.name}", style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),overflow: TextOverflow.ellipsis,maxLines: 2,),
                  const SizedBox(height: 5),
                  Text(
                    '${site.description}',
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),

                  Row(children: [
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                    const SizedBox(width: 5),
                    Text("${site.averageRating}",  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: mainColor),),
                  ]),
                ]),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
