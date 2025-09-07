import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/payment_page/controller/payment_bloc.dart';
import 'package:travel_app/main_page/main_page.dart';

class SuccessPaymentScreen extends StatelessWidget {
  final String sessionId;
   SuccessPaymentScreen({super.key, required this.sessionId,});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create:(context)=>PaymentBloc(),
  child: Scaffold(
      backgroundColor: Colors.green.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_circle,color: mainColor ,size: 50,),
              const SizedBox(height: 20),
               Text(
                'تم الدفع بنجاح ',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),
              ),
              const SizedBox(height: 10),
              Text(
                'معرّف الجلسة:\n$sessionId',
                textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),

              ),
              const SizedBox(height: 40),
              Container(
                width: double.infinity,
                child: BlocConsumer<PaymentBloc, PaymentState>(
  listener: (context, state) {
    if(state is ValidatePaymentSuccess){
      Navigator.pop(context,true);
     // navigateAndPop(context: context, page: MainPage());
    }
  },
  builder: (context, state) {
    PaymentBloc bloc=BlocProvider.of(context);
    return state is ValidatePaymentLoading? Center(child: CircularProgressIndicator(color: mainColor,),):ButtomComponent(
                  onPressed: () {
                    bloc.add(ValidatePaymentEvent(sessionId: sessionId));
                  },
                  text: 'تاكيد الحجز',
                );
  },
),
              ),
            ],
          ),
        ),
      ),
    ),
);
  }
}
