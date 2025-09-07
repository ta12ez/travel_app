import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/country_detiles/model/show_more_trip_model.dart';
import 'package:travel_app/features/group_trip_details_screen/group_trip_details.dart';
import 'package:travel_app/features/trip_detiles/controller/trip_detils_bloc.dart';
import 'package:travel_app/features/trip_detiles/model/site_detailes_model.dart';

class ShowMoreGroupTripCard extends StatelessWidget {
  GroupTrip trip;

  ShowMoreGroupTripCard({Key? key,  required this.trip,}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    TripDetilsBloc bloc = BlocProvider.of<TripDetilsBloc>(context);
    return InkWell(
      onTap:(){
       print( trip.id);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => GroupTripDetails(
              id: trip.id!,

            ),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.hardEdge,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            height: screenHeight(context)*0.2,
            child: Stack(
              children: [
                Image.network(trip.imageUrl??"", height: screenHeight(context)*0.2, width: double.infinity, fit: BoxFit.cover),
                // BlocBuilder<TripDetilsBloc, TripDetilsState>(
                //   builder: (context, state) {
                //     return Positioned(
                //       top: 0,
                //       left: 0,
                //       child: IconButton(
                //         constraints: BoxConstraints(),
                //         padding: EdgeInsets.zero,
                //         icon: CircleAvatar(
                //           backgroundColor: whitColor,
                //           radius: 20,
                //           child: Icon(
                //             trip.==null?  Icons.favorite_border_outlined:Icons.favorite,
                //             color: Colors.red,
                //             size: 20,
                //           ),
                //         ),
                //         onPressed: (){
                //           bloc.add(FavoriteGroupTripEvent(id: trip.id!));
                //
                //         },
                //       ),
                //     );
                //   },
                // ),
                if(trip.discountPercentage!=null&&trip.discountPercentage!=0)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                          color: mainColor,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(50))

                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Column(
                          children: [
                            Text("عرض",style: Theme.of(context).textTheme.bodySmall?.copyWith(color: whitColor),),
                            SizedBox(height: 5,),
                            Text("${trip.discountPercentage}%",style: Theme.of(context).textTheme.bodySmall?.copyWith(color: whitColor),),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("${trip.destinationName}", style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),overflow: TextOverflow.ellipsis,maxLines: 2,),
              const SizedBox(height: 5),
              Text(
                '${trip.details}',
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),

              Row(children: [
                const Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 5),
                Text("${trip.averageRating}",  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: mainColor),),
                const Spacer(),
                if(trip.discountPercentage!=null&&trip.discountPercentage!=0)
                  Text("\$${trip.finalPrice}",  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: mainColor)),
                const SizedBox(width: 5),

                Text("\$${trip.cost}", style: Theme.of(context).textTheme.bodyMedium?.copyWith(color:trip.discountPercentage!=null&&trip.discountPercentage!=0? Colors.grey:mainColor, decoration: trip.discountPercentage != null && trip.discountPercentage != 0
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,)),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}
