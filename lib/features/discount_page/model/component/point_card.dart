import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/component/text_from_filde_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/discount_page/controller/descount_bloc.dart';

class PointCard extends StatelessWidget {
  TextEditingController controller = TextEditingController();
   PointCard({super.key});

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
              Row(
                children: [
                  Text(
                    "عدد نقاطك:",
                    style: theme.titleSmall!.copyWith(color: mainColor),
                  ),
                  SizedBox(width: 5),
                  Text("${bloc.userPoint}", style: theme.titleSmall),
                ],
              ),
              SizedBox(height: 10),
              Text(
                "يمكنك الاستفادة من النقاط حيث ان النقطة تخصم 100 ليرة و يمكنك الخصم حتى 40% من السعر",
                style: theme.bodySmall!.copyWith(color: Colors.grey),
              ),
              SizedBox(height: 10),
              Text(
                "ادخل عدد النقاط:",
                style: theme.bodyMedium!.copyWith(color: mainColor),
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: Theme.of(
                          context,
                        ).cardColor.withOpacity(0.5),
                        border: Border.all(color: mainColor),
                      ),
                      child: TextFromFildeComponent(
                        controller: controller,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  state is ApplyDiscountPointLoadingState? CircularProgressIndicator(color: mainColor,): Expanded(
                    child: ButtomComponent(

                      text: "تطبيق",
                      onPressed: () {
                        if(bloc.isDisscountApply||state is CreatePaySessionLoadingState){
                          showToast(msg: "لا يمكنك تطبيق الخصم الان", state: ToastState.ERORR);
                        }
                       else{
                          bloc.add(ApplyDiscountPointEvent(price: bloc.paymentReservationModel!.totalCost!, id: bloc.paymentReservationModel!.id!, point: controller.text));

                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
  },
),
    );
  }
}
