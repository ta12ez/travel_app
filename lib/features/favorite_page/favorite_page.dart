import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/favorite_enum.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/country_detiles/country_detiles.dart';
import 'package:travel_app/features/favorite_page/component/favorite_group_trip_list.dart';
import 'package:travel_app/features/favorite_page/component/favorite_list.dart';
import 'package:travel_app/features/favorite_page/component/tap_bar.dart';
import 'package:travel_app/features/favorite_page/controller/favorite_bloc.dart';
import 'package:travel_app/features/group_trip_details_screen/group_trip_details.dart';
import 'package:travel_app/features/login_screen/login_screen.dart';
import 'package:travel_app/features/trip_detiles/trip_detils.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final theme = Theme.of(context).textTheme;

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,


      child: BlocProvider(
  create: (context) => FavoriteBloc()..add(GetTouristicSiteEvent())..add(GetGroupTripEvent()),
  child: Builder(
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
      FavoriteBloc bloc = BlocProvider.of<FavoriteBloc>(context);
      return DefaultTabController(
            length: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 10),
                FavoriteTapBar(),
                const SizedBox(height: 10),
                Expanded(
                  child:  TabBarView(
                    children: [
                      RefreshIndicator(
                          onRefresh: () async {
                            print("tt");

                            bloc.add(GetTouristicSiteEvent());
                           // bloc.add(GetGroupTripEvent());
                          },
                          displacement: 10,
                          color: mainColor,
                          backgroundColor: Theme.of(context).cardColor,
                          child: FavoritesList()),
                      RefreshIndicator(
                          onRefresh: () async {
                            print("tt");

                            //bloc.add(GetTouristicSiteEvent());
                            bloc.add(GetGroupTripEvent());
                          },
                          displacement: 10,
                          color: mainColor,
                          backgroundColor: Theme.of(context).cardColor,
                          child: FavoritesGroupTripList()),
                    ],
                  ),
                ),
              ],
            ),
          );
    }
  ),
),
    );
  }
}


