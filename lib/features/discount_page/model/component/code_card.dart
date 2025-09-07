import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/discount_page/controller/descount_bloc.dart';

class CodeCard extends StatelessWidget {
  const CodeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: BlocBuilder<DescountBloc, DescountState>(
  builder: (context, state) {
    DescountBloc bloc = BlocProvider.of<DescountBloc>(context);
    return Card(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  "خصم التحديات",
                  style: theme.titleSmall!.copyWith(color: mainColor),
                ),
                SizedBox(height: 10),
                Text(
                  "اذا كنت قد اتممت احد التحديات فيمكنك الاستفادة من هذا الخصم",
                  style: theme.bodySmall!.copyWith(color: Colors.grey),
                ),
                SizedBox(height: 20),
               state is ApplyDiscountCodeLoadingState? CircularProgressIndicator(color: mainColor,):Container(
                    width: double.infinity,
                    child: ButtomComponent(text: "تطبيق", onPressed: () {
                      if(bloc.isDisscountApply||state is CreatePaySessionLoadingState){
                        showToast(msg: "لا يمكنك تطبيق الخصم الان", state: ToastState.ERORR);
                      }
                      else{
                        bloc.add(ApplyDiscountCodeEvent(id: bloc.paymentReservationModel!.id!));

                      }
                    })),
              ],
            ),
          ),
        );
  },
),


    );
  }
}
