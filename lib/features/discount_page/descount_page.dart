import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/text_from_filde_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/discount_page/controller/descount_bloc.dart';
import 'package:travel_app/features/discount_page/model/component/code_card.dart';
import 'package:travel_app/features/discount_page/model/component/point_card.dart';
import 'package:travel_app/features/payment_page/payment_page.dart';

class DescountPage extends StatelessWidget {
   int id;
   DescountPage({super.key,required this.id});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocProvider(
  create: (context) => DescountBloc()..add(GetReservationEvent(id: id))..add(GetUserPointEvent()),
  child: Scaffold(
        appBar:  AppBarComponent(),
        body: BlocConsumer<DescountBloc, DescountState>(
          listener: (context,state) async{
            final bloc = BlocProvider.of<DescountBloc>(context);
               if (state is CreatePaySessionSuccessState) {
                 final result =await  Navigator.push(context, MaterialPageRoute(builder: (context)=>PaymentPage(urlPay: state.url)));
                 print(result);
                 print("ممممممممممممممممممممممممممممممممممممممممممممممممممممممممم");
                 Navigator.pop(context,result);
                 // if(result==true){
                 //
                 // }
                 // Navigator.pushReplacement(
                 //   context,
                 //   MaterialPageRoute(builder: (context) => PaymentPage(urlPay: state.url)),
                 // );
               }
               if (state is ApplyDiscountPointSuccessState) {
                 showDialog(
                   context: context,
                   barrierDismissible: true,
                   builder: (context) {
                     return AlertDialog(
                       title: Text("تم تطبيق الخصم",style: Theme.of(context).textTheme.titleSmall!.copyWith(color: mainColor)),
                       content: Column(
                         mainAxisSize: MainAxisSize.min,
                         children: [
                           Text("يمكنك الآن الدفع بالمبلغ الجديد:",style: Theme.of(context).textTheme.bodyMedium),
                           SizedBox(height: 10),
                           Text(
                             "${state.discountPointModel.newPrice}",
                             style: Theme.of(context).textTheme.titleSmall
                           ),
                         ],
                       ),
                       actions: [
                         // TextButton(
                         //   onPressed: () {
                         //     Navigator.pop(context);
                         //     bloc
                         //       ..add(GetReservationEvent(id: id))..add(
                         //         GetUserPointEvent());
                         //   },
                         //   child: Text("إغلاق"),
                         // ),
                         ButtomComponent(text: "ادفع الآن", onPressed:  () {
                           Navigator.pop(context);
                           bloc
                               .add(CreatePaySessionEvent(id:bloc.paymentReservationModel!.id!));
                         }),
                       ],
                     );
                   },
                 ).then((_) {
                   // bloc
                   //   ..add(GetReservationEvent(id: id))..add(
                   //     GetUserPointEvent());
                 });
               }
               if (state is ApplyDiscountCodeSuccessState) {
                 showDialog(
                   context: context,
                   barrierDismissible: true,
                   builder: (context) {
                     return AlertDialog(
                       title: Text("تم تطبيق الخصم", style: Theme.of(context).textTheme.titleSmall!.copyWith(color: mainColor)),
                       content: Column(
                         mainAxisSize: MainAxisSize.min,
                         children: [
                           Text("يمكنك الآن الدفع بالمبلغ الجديد:",style: Theme.of(context).textTheme.bodyMedium),
                           SizedBox(height: 10),
                           Text(
                             "${state.discountCodeModel.finalPrice}",style: Theme.of(context).textTheme.titleSmall!.copyWith(color: mainColor)
                           ),
                         ],
                       ),
                       actions: [
                         // TextButton(
                         //   onPressed: () {
                         //     Navigator.pop(context);
                         //     bloc
                         //       ..add(GetReservationEvent(id: id))
                         //       ..add(GetUserPointEvent());
                         //   },
                         //   child: Text("إغلاق"),
                         // ),
                         ButtomComponent(text: "ادفع الآن", onPressed:  () {
                           bloc
                               .add(CreatePaySessionEvent(id:bloc.paymentReservationModel!.id!));
                           Navigator.pop(context);
                         }),
                       ],
                     );
                   },
                 ).then((_) {
                   // bloc
                   //   ..add(GetReservationEvent(id: id))
                   //   ..add(GetUserPointEvent());
                 });
               }



           },
  builder: (context, state) {
            DescountBloc bloc = BlocProvider.of<DescountBloc>(context);
            if(state is GetReservationLoadingState||state is GetPointLoadingState) {
              return Center(child: CircularProgressIndicator(color: mainColor,),);
            } else if(bloc.userPoint!=null&&bloc.paymentReservationModel!=null){
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${bloc.paymentReservationModel?.groupTrip?.destinationName}",
                        style: theme.titleMedium!.copyWith(color: mainColor),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "${bloc.paymentReservationModel?.groupTrip?.details}",
                        style: theme.bodyMedium!.copyWith(color: Colors.grey),
                      ),
                      SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "price:",
                            style: theme.bodyLarge!.copyWith(color: mainColor),
                          ),
                          SizedBox(width: 5),
                          Text("${bloc.paymentReservationModel?.totalCost}", style: theme.bodyLarge),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        "اختر طريقة خصم:",
                        style: theme.titleSmall!.copyWith(color: mainColor),
                      ),
                      SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          InkWell(
                            onTap: (){

                              bloc.add(ChangeDiscuntModeEvent(discuntMode: "point"));
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                color:bloc.mode=="point"? mainColor:Colors.grey,
                              ),
                              padding: const EdgeInsets.all(10),
                              child: Text(
                                "خصم بالنقاط",
                                style: theme.bodyMedium!.copyWith(color: whitColor),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: (){

                              bloc.add(ChangeDiscuntModeEvent(discuntMode: "code"));

                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                color:bloc.mode=="code"? mainColor:Colors.grey,
                              ),
                              padding: const EdgeInsets.all(10),
                              child: Text(
                                "خصم بالكود",
                                style: theme.bodyMedium!.copyWith(color: whitColor),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20,),
                      if(bloc.mode=="code")
                        CodeCard(),
                      if(bloc.mode=="point")
                        PointCard(),

                      SizedBox(height: 20),

                      state is CreatePaySessionLoadingState? Center(child: CircularProgressIndicator(color: mainColor,),):Container(
                        width: double.infinity,
                        child: ButtomComponent(text: "ادفع مباشرة", onPressed: () {
                          bloc.add(CreatePaySessionEvent(id:bloc.paymentReservationModel!.id!));
                        }),
                      ),
                    ],
                  ),
                ),
              );

            }else{
              return Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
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
              );
            }
  },
),
      ),
),
    );
  }
}
