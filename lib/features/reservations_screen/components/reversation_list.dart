import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:travel_app/core/component/shimmer_component.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/reservations_screen/components/reservation_card.dart';
import 'package:travel_app/features/reservations_screen/controller/reservation_bloc.dart';

class ReversationList extends StatelessWidget {
 final String resrvationState;
  const ReversationList({super.key,required this.resrvationState});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReservationBloc, ReservationState>(
      builder: (context, state) {
        ReservationBloc bloc=BlocProvider.of<ReservationBloc>(context);
        if(state is GetReservationLoadingState||state is GetPaidReservationLoadingState){
          return Padding(
            padding: const EdgeInsets.all(10.0),
            child: ShimmerComponent(height:screenHeight(context)*0.3 , width: double.infinity,itemCount: 10,scrollDirection: Axis.vertical,),
          );
          return Center(child: CircularProgressIndicator(color: mainColor,),);
        }
       else if(resrvationState == "paid"&&bloc.paidReservation!=null && bloc.paidReservation!.isNotEmpty)
       {
         return AnimationLimiter(
           child: ListView.separated(
           //  shrinkWrap: true,
             physics: const AlwaysScrollableScrollPhysics(),
             padding: const EdgeInsets.symmetric(horizontal: 10),
             itemCount:bloc.paidReservation!.length ,
             separatorBuilder: (_, __) => const SizedBox(height: 8),
             itemBuilder: (context, index) {
               return AnimationConfiguration.staggeredList(
                 position: index,
                 delay: const Duration(milliseconds: 100),
                 child: SlideAnimation(
                   duration: const Duration(milliseconds: 600),
                   horizontalOffset: 50.0,
                   child: FadeInAnimation(
                     duration: const Duration(milliseconds: 600),
                     child: ReservationCard(
                      reservationModel: bloc.paidReservation![index],
                     ),
                   ),
                 ),
               );
             },
           ),
         );

       }
        else if(resrvationState == "pending"&&bloc.pendingReservation!=null && bloc.pendingReservation!.isNotEmpty)
        {
          print(bloc.pendingReservation);
          return AnimationLimiter(
            child: ListView.separated(
            //  shrinkWrap: true,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: bloc.pendingReservation!.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                return AnimationConfiguration.staggeredList(
                  position: index,
                  delay: const Duration(milliseconds: 100),
                  child: SlideAnimation(
                    duration: const Duration(milliseconds: 600),
                    horizontalOffset: 50.0,
                    child: FadeInAnimation(
                      duration: const Duration(milliseconds: 600),
                      child: ReservationCard(
                      reservationModel: bloc.pendingReservation![index],
                      ),
                    ),
                  ),
                );
              },
            ),
          );

        }
        else if(resrvationState == "approved"&&bloc.approvedReservation!=null && bloc.approvedReservation!.isNotEmpty)
        {
          return AnimationLimiter(
            child: ListView.separated(
           //   shrinkWrap: true,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: bloc.approvedReservation!.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                return AnimationConfiguration.staggeredList(
                  position: index,
                  delay: const Duration(milliseconds: 100),
                  child: SlideAnimation(
                    duration: const Duration(milliseconds: 600),
                    horizontalOffset: 50.0,
                    child: FadeInAnimation(
                      duration: const Duration(milliseconds: 600),
                      child: ReservationCard(
                       reservationModel: bloc.approvedReservation![index],
                      ),
                    ),
                  ),
                );
              },
            ),
          );

        }
        else{
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * 0.3),
              Icon(Icons.error_outline, size: 40, color: mainColor),
              Center(
                child: Text(
                  "No data",
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),
                ),
              ),
            ],
          );

        }
      },
    );
  }
}
