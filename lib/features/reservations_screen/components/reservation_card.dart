import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/discount_page/descount_page.dart';
import 'package:travel_app/features/payment_page/payment_page.dart';
import 'package:travel_app/features/reservations_screen/controller/reservation_bloc.dart';
import 'package:travel_app/features/reservations_screen/model/reservation_model.dart';

class ReservationCard extends StatelessWidget {
  final ReservationModel reservationModel;
  const ReservationCard({super.key,required this.reservationModel});

  @override
  Widget build(BuildContext context) {
    ReservationBloc bloc = BlocProvider.of<ReservationBloc>(context);
    final localizer = AppLocalizations.of(context);

    return Card(

      clipBehavior: Clip.hardEdge,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${reservationModel.groupTrip?.destinationName}",style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),),
              SizedBox(height: 10,),
              Text("${reservationModel.groupTrip?.details}",style: Theme.of(context).textTheme.bodyMedium,),

              SizedBox(height: 10,),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text("${localizer.translate("coast")}:",style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: mainColor),),
                SizedBox(width: 5,),
                Expanded(child: Text(" ${reservationModel.totalCost}",style: Theme.of(context).textTheme.bodyMedium,)),

              ],),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text("${localizer.translate("number_of_people")}:",style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: mainColor),),
                SizedBox(width: 5,),
                Expanded(child: Text(" ${reservationModel.numberOfPeople}",style: Theme.of(context).textTheme.bodyMedium,)),

              ],),
              SizedBox(height: 20,),
              reservationModel.isPaid ==0?
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if(reservationModel.status!="cancelled")
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (){
                        bloc.add(CancelReservationEvent(id: reservationModel.id!));
                      },
                      style: ElevatedButton.styleFrom(backgroundColor:Colors.grey),
                      child:  Text(localizer.translate('cancel_reservation'),style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: whitColor),),
                    ),
                  ),
                  if(reservationModel.status == "confirmed")
                  SizedBox(width: 10,),
                  if(reservationModel.status == "confirmed")
                    Expanded(
                    child: ElevatedButton(

                      onPressed: ()async{
                        // try{
                        //   final response = await DioHelper.getData(url: ApiConstance.createPayment(1),token: HeaderConstant.token,);
                        //   if(response.statusCode==200&&response.data!=null){
                        //     navigatTo(context: context, page: PaymentPage(urlPay:response.data["url"] ));
                        //    // url = response.data["url"];
                        //  //   emit(CreatePaySessionSuccessState(url: url!));
                        //   }else{
                        //  //   emit(CreatePaySessionErrorState(error: "حدث خطا"));
                        //   }
                        // } catch (e){
                        //   print(e.toString());
                        // //  emit(CreatePaySessionErrorState(error: "حدث خطا"));
                        // }

                        final result =await  Navigator.push(context, MaterialPageRoute(builder: (context)=>DescountPage(id:reservationModel.id! )));
                        print(result);
                        print("ممممممممممممممممممممممممممممممممممممممممممممممممممممممممم");

                        if(result==true){

                          bloc.add(GetReservationEvent());
                          bloc.add(GetPaidReservationEvent());
                        }
                        },
                      style: ElevatedButton.styleFrom(backgroundColor:mainColor),
                      child:  Text(localizer.translate('paid'),style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: whitColor),),
                    ),
                  ),
                ],
              ):Center(child: Text("Paid",style: Theme.of(context).textTheme.titleSmall!.copyWith(color: mainColor),),),

            ],
          ),
        ),
      ),
    );
  }
}
