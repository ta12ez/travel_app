import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/search_textfild.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/country_detiles/country_detiles.dart';
import 'package:travel_app/features/home_page/component/show_more_group_trip_list.dart';
import 'package:travel_app/features/home_page/controller/home_bloc.dart';
import 'package:travel_app/features/home_page/model/home_group_trip.dart';
import 'package:travel_app/features/home_page/model/site_model.dart';
import 'package:travel_app/features/search_page/search_page.dart';
import 'package:travel_app/main_page/controller/main_bloc.dart';

import 'component/show_more_list.dart';

class ShowMoreGroupPage extends StatelessWidget {
  String sitesType;
  final String title;
  HomeBloc bloc;
  ShowMoreGroupPage({
    super.key,
    required this.title,
    required this.sitesType,
    required this.bloc,
  });

  @override
  Widget build(BuildContext context) {
    MainBloc mainBloc = BlocProvider.of<MainBloc>(context);

    final theme = Theme.of(context).textTheme;

    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocProvider.value(
        value: bloc,
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              title,
              style: theme.titleSmall?.copyWith(color: mainColor),
            ),
            iconTheme: const IconThemeData(color: mainColor),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: RefreshIndicator(
              onRefresh: () async {
                bloc.add(GetHomeGovernDataEvent());
                bloc.add(GetHomeLatestDataEvent());
                bloc.add(GetHomeOffersDataEvent());
                bloc.add(GetHomeGroupTripDataEvent());

              },
              displacement: 10,
              color: mainColor,
              backgroundColor: Theme.of(context).cardColor,
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SearchPage(type: 'group_trip',)),
                      );
                    },
                    child: SearchTextfild(autofocus: false, enabled: false),
                  ),
                  BlocBuilder<HomeBloc, HomeState>(
                    builder: (context, state) {
                      List<HomeGroupTrip> sites = [];
                      if (sitesType == "group_trip") {
                        sites = bloc.groupTrip!;
                        if(state is GetLatestSiteLoadingState){
                          return Center(child: CircularProgressIndicator(color: mainColor,),);
                        }
                      } else if (sitesType == "offers") {
                        sites = bloc.latestWithOffers!;
                        if(state is GetLatestSiteWithOffersLoadingState){
                          return Center(child: CircularProgressIndicator(color: mainColor,),);
                        }
                      }
                      if (sites.isEmpty||sites==null) {
                        return Column(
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
                        );
                      }
                      return ShowMoreGroupTripList(trip: sites);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
