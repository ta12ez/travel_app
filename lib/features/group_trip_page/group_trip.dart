import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/search_textfild.dart';
import 'package:travel_app/core/component/shimmer_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/group_trip_page/controller/group_trip_bloc.dart';
import 'package:travel_app/features/search_page/search_page.dart';

import '../group_trip_page/component/filter_commponent.dart';
import '../group_trip_details_screen/group_trip_details.dart';
import 'component/group_trip_card.dart';

class GroupTrip extends StatelessWidget {
  const GroupTrip({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,

      child: BlocProvider(
        create: (context) => GroupTripBloc()..add(GetGroupTripsEvent()),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Builder(
            builder: (context) {
              GroupTripBloc bloc = BlocProvider.of<GroupTripBloc>(context);

              return RefreshIndicator(
                onRefresh: () async {
                  bloc.add(GetGroupTripsEvent());
                },
                displacement: 10,
                color: mainColor,
                backgroundColor: Theme.of(context).cardColor,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Text(
                    //   localizer.translate('group_trip'),
                    //   style: Theme.of(
                    //     context,
                    //   ).textTheme.titleMedium?.copyWith(color: mainColor),
                    // ),
                    //SizedBox(height: 10),
                    InkWell(
                      onTap:
                          () => _navigateFade(
                            context,
                            SearchPage(type: 'group_trip'),
                          ),
                      child: SearchTextfild(autofocus: false, enabled: false),
                    ),
                    SizedBox(height: 5),

                    const FilterCommponent(),

                    SizedBox(height: 10),
                    BlocBuilder<GroupTripBloc, GroupTripState>(
                      builder: (context, state) {
                        //  GroupTripBloc bloc = BlocProvider.of<GroupTripBloc>(context);
                        if (state is GetGroupTripsLoadingState) {
                          return Expanded(
                            child: ShimmerComponent(
                              height: screenHeight(context) * 0.3,
                              width: double.infinity,
                              scrollDirection: Axis.vertical,
                            ),
                          );
                        } else if (bloc.groupTrips != null &&
                            bloc.groupTrips!.isNotEmpty) {
                          return Expanded(
                            child: ListView.separated(
                              physics: AlwaysScrollableScrollPhysics(),
                              itemBuilder:
                                  (context, index) => GroupTripCard(
                                    groupTripModel: bloc.groupTrips![index],
                                  ),
                              separatorBuilder:
                                  (context, index) => const SizedBox(height: 5),
                              itemCount: bloc.groupTrips!.length,
                            ),
                          );
                        } else {
                          return SingleChildScrollView(
                            physics: AlwaysScrollableScrollPhysics(),

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,

                                    children: [
                                      Icon(
                                        Icons.error_outline,
                                        size: 40,
                                        color: mainColor,
                                      ),
                                      Text(
                                        "No data",
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(color: mainColor),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _navigateFade(BuildContext context, Widget page) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }
}
