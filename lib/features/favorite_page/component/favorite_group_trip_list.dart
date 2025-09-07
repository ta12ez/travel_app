import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/shimmer_component.dart';
import 'package:travel_app/core/constant/favorite_enum.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/favorite_page/component/favorite_group_trip_item.dart';
import 'package:travel_app/features/favorite_page/component/favorite_item.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:travel_app/features/favorite_page/controller/favorite_bloc.dart';

import '../../../core/constant/color.dart';


class FavoritesGroupTripList extends StatelessWidget {

  const FavoritesGroupTripList();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteBloc, FavoriteState>(
      buildWhen: (previous, current) =>
      current is GetGroupTripLoadingState ||
          current is GetGroupTripErorrState ||
          current is GetGroupTripSuccessState ||
          current is FavoriteLoadingState ||
          current is FavoriteSuccessState ||
          current is FavoriteErorrState,
      builder: (context, state) {
       FavoriteBloc bloc = BlocProvider.of<FavoriteBloc>(context);
       if(state is GetTouristicSiteLoadingState){
         return Padding(
           padding: const EdgeInsets.all(10.0),
           child: ShimmerComponent(height:screenHeight(context)*0.3 , width: double.infinity,itemCount: 10,scrollDirection: Axis.vertical,),
         );
       }
       else if(bloc.groupTrip!=null&&bloc.groupTrip!.isNotEmpty){
         return AnimationLimiter(
           child: ListView.separated(
             physics: AlwaysScrollableScrollPhysics(),
             padding: const EdgeInsets.symmetric(horizontal: 10),
             itemCount: bloc.groupTrip!.length,
             separatorBuilder: (_, __) => const SizedBox(height: 8),
             itemBuilder: (context, index) {

               return AnimationConfiguration.staggeredList(
                 position: index,
                 delay: const Duration(milliseconds: 100),
                 child: SlideAnimation(
                   duration: const Duration(milliseconds: 600),
                   horizontalOffset: 50.0, // 👈 من اليمين إلى اليسار
                   child: FadeInAnimation(
                     duration: const Duration(milliseconds: 600),
                     child: FavoriteGroupTripItem(
                       groupTripModel:bloc.groupTrip![index] ,
                       bloc: bloc,
                     ),
                   ),
                 ),
               );
             },
           ),
         );

       }
       else{
         return SingleChildScrollView(
           physics: AlwaysScrollableScrollPhysics(),

           child: Column(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Center(
                 child: Column(
                   mainAxisAlignment: MainAxisAlignment.center,

                   children: [
                     Icon(Icons.error_outline, size: 40, color: mainColor),
                     Text(
                       "No data",
                       style: Theme.of(
                         context,
                       ).textTheme.titleSmall?.copyWith(color: mainColor),
                     ),
                   ],
                 ),
               ),
             ],
           ),
         );
       }
      },
    );
  }

}

// (context, index) {
//         final item = favorites[index];
//         return FavoriteItem(
//           image: "assets/images/test1.jpg",
//           title: item['title'],
//           destinationPage: destinationPage!,
//         );
//       },
//ListView.separated(
//       physics: const BouncingScrollPhysics(),
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       itemCount: favorites.length,
//       separatorBuilder: (_, __) => const SizedBox(height: 8),
//       itemBuilder: (context, index) {
//       final item = favorites[index];
//
//       return TweenAnimationBuilder<Offset>(
//         tween: Tween<Offset>(
//           begin: const Offset(1, 0),
//           end: Offset.zero,
//         ),
//         duration: Duration(milliseconds: 1000 + (index * 100)),
//         curve: Curves.easeOut,
//         builder: (context, offset, child) {
//           return Transform.translate(
//             offset: Offset(offset.dx * 50, 0),
//             child: Opacity(
//               opacity: 1 - offset.dx.abs(),
//               child: FavoriteItem(
//                 image: "assets/images/test1.jpg",
//                 title: item['title'],
//                 destinationPage: destinationPage,
//               ),
//             ),
//           );
//         },
//       );
//     }
//
//     );