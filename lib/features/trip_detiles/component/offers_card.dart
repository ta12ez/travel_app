import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/group_trip_details_screen/group_trip_details.dart';
import 'package:travel_app/features/trip_detiles/controller/trip_detils_bloc.dart';
import 'package:travel_app/features/trip_detiles/model/ditailes_site_model.dart';
import 'package:travel_app/features/trip_detiles/model/site_detailes_model.dart';
import 'package:travel_app/features/trip_detiles/trip_detils.dart';

class OffersCard extends StatelessWidget {
  GroupTrip site;
  OffersCard({super.key,required this.site});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        print(site.id);
        navigatTo(context: context, page: GroupTripDetails(id: site.id!,));
      },

      child: Container(
        width: screenWidth(context)*0.45,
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
                    borderRadius: BorderRadius.vertical(top: Radius.circular(5))
                ),
                child: Stack(
                  children: [
                    Image.network(
                      site.imageUrl??"",
                      fit: BoxFit.cover,
                      height: screenHeight(context)*0.25,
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
//                     BlocBuilder<TripDetilsBloc, TripDetilsState>(
//   builder: (context, state) {
//     TripDetilsBloc bloc = BlocProvider.of<TripDetilsBloc>(context);
//     return Positioned(
//                       top: 0,
//                       left: 0,
//                       child: IconButton(
//                         constraints: BoxConstraints(),
//                         padding: EdgeInsets.zero,
//                         icon: CircleAvatar(
//                           backgroundColor: whitColor,
//
//                           radius: 20,
//                           child: Icon(
//                             site.favoriteId!=null?   Icons.favorite:Icons.favorite_border_outlined,
//                             color: Colors.red,
//                             size: 20,
//                           ),
//                         ),
//                         onPressed: (){bloc.add(FavoriteSiteEvent(id: site.id!));},
//                       ),
//                     );
//   },
// ),
                    if(site.discountPercentage!=null&&site.discountPercentage!=0)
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
                                Text("${site.discountPercentage}%",style: Theme.of(context).textTheme.bodySmall?.copyWith(color: whitColor),),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 5,),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5.0),
                  child: Text("${site.destinationName}",style: Theme.of(context).textTheme.titleSmall,overflow: TextOverflow.ellipsis,maxLines: 2,),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Row(children: [
                  Expanded(child: Text("\$${site.cost}", style: Theme.of(context).textTheme.bodySmall?.copyWith(color:site.discountPercentage!=null&&site.discountPercentage!=0? Colors.grey:mainColor,),overflow: TextOverflow.ellipsis,)),
                  SizedBox(width: 5,),
                  if(site.discountPercentage!=null&&site.discountPercentage!=0)
                    Expanded(child: Text("\$${site.finalPrice}",  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: mainColor),overflow: TextOverflow.ellipsis,)),


                  const Icon(Icons.star, color: Colors.amber, size: 20),
                  const SizedBox(width: 5),
                  Text("${site.averageRating}", style: Theme.of(context).textTheme.bodySmall),
                ]),
              )
            ],
          ),
        ),
      ),
    );
  }
}
