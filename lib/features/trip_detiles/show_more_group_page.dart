import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/search_textfild.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/search_page/search_page.dart';
import 'package:travel_app/features/trip_detiles/controller/trip_detils_bloc.dart';
import 'package:travel_app/features/trip_detiles/model/site_detailes_model.dart';
import 'package:travel_app/main_page/controller/main_bloc.dart';

import 'component/show_more_group_trip_list.dart';



class ShowMoreGroupPage extends StatelessWidget {
  int id;
  String sitesType;
  final String title;
  TripDetilsBloc bloc;
  ShowMoreGroupPage({
    super.key,
    required this.id,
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
          appBar:  AppBarComponent(),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: RefreshIndicator(
              onRefresh: () async {

                bloc.add(GetDetailesSiteEvent(id: id));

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
                  BlocBuilder<TripDetilsBloc, TripDetilsState>(
                    builder: (context, state) {
                      List<GroupTrip> sites = [];
                      if(state is GetDetailesSiteLoadingState){
                        return Center(child: CircularProgressIndicator(color: mainColor,),);
                      }else if(bloc.trips!=null&&bloc.trips!.isNotEmpty){
                        sites = bloc.trips!;
                        print(sites);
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
