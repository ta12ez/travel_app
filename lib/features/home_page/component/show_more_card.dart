import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/country_detiles/model/show_more_trip_model.dart';
import 'package:travel_app/features/home_page/controller/home_bloc.dart';
import 'package:travel_app/features/home_page/model/site_model.dart';
import 'package:travel_app/features/trip_detiles/trip_detils.dart';

class ShowMoreCard extends StatelessWidget {
  SiteModel site;

   ShowMoreCard({Key? key,  required this.site,}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    HomeBloc bloc = BlocProvider.of<HomeBloc>(context);
    return InkWell(
      onTap:(){
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TripDetails(
              id: site.id!,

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
                Image.network(site.imageUrl??"", height: screenHeight(context)*0.2, width: double.infinity, fit: BoxFit.cover),
                BlocBuilder<HomeBloc, HomeState>(
  builder: (context, state) {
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
                      site.favoriteId==null?  Icons.favorite_border_outlined:Icons.favorite,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                    onPressed: (){
                      bloc.add(FavoriteSiteEvent(id: site.id!));

                    },
                  ),
                );
  },
),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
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
        ]),
      ),
    );
  }
}
