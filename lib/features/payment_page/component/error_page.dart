import 'package:flutter/material.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/main_page/main_page.dart';

class ErorrPaymentScreen extends StatelessWidget {
  //final String sessionId;

  const ErorrPaymentScreen({super.key, });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error,color: mainColor ,size: 50,),
              const SizedBox(height: 20),
              Text(
                'خطأ بتاكيد الدفع',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),
              ),
              // const SizedBox(height: 10),
              // Text(
              //   'معرّف الجلسة:\n$sessionId',
              //   textAlign: TextAlign.center,
              //   style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
              //
              // ),
              const SizedBox(height: 40),
              Container(
                width: double.infinity,
                child: ButtomComponent(
                  onPressed: () {
                   // navigateAndPop(context: context, page: MainPage());
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                text: 'العودة للصفحة الرئيسية',
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
