import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/favorite_enum.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/login_screen/login_screen.dart';
import 'package:travel_app/features/reservations_screen/components/reversation_list.dart';
import 'package:travel_app/features/reservations_screen/components/tap_bar.dart';
import 'package:travel_app/features/reservations_screen/controller/reservation_bloc.dart';

class ReservationScreen extends StatelessWidget {
  const ReservationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,


      child: BlocProvider(
        create: (context) => ReservationBloc()..add(GetReservationEvent())..add(GetPaidReservationEvent()),
        child:  Builder(
            builder: (context) {
              if(HeaderConstant.token==""){
                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(localizer.translate("please_log_in"),style: theme.titleSmall!.copyWith(color: mainColor),),
                        SizedBox(height: 10,),
                        SizedBox(
                            width: double.infinity,
                            child: ButtomComponent(text: localizer.translate("login"), onPressed: (){navigateAndPop(context: context, page: LoginScreen());})),
                      ],
                    ),
                  ),
                );
              }
              ReservationBloc bloc = BlocProvider.of<ReservationBloc>(context);
              return DefaultTabController(
                length: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 10),
                    ReservationTapBar(),
                    const SizedBox(height: 10),
                    Expanded(
                      child:  TabBarView(
                        children: [
                          RefreshIndicator(
                              onRefresh: () async {
                                print("tt");
                                bloc.add(GetReservationEvent());
                                bloc.add(GetPaidReservationEvent());
                              },
                              displacement: 10,
                              color: mainColor,
                              backgroundColor: Theme.of(context).cardColor,child: ReversationList(resrvationState: "pending",)),
                          RefreshIndicator(
                              onRefresh: () async {
                                print("tt");
                                bloc.add(GetReservationEvent());
                                bloc.add(GetPaidReservationEvent());
                              },
                              displacement: 10,
                              color: mainColor,
                              backgroundColor: Theme.of(context).cardColor,child: ReversationList(resrvationState: "approved",)),
                          RefreshIndicator(
                              onRefresh: () async {
                                print("tt");
                                bloc.add(GetReservationEvent());
                                bloc.add(GetPaidReservationEvent());
                              },
                              displacement: 10,
                              color: mainColor,
                              backgroundColor: Theme.of(context).cardColor,child: ReversationList(resrvationState: "paid",)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
        )
      ),
    );
  }
}


