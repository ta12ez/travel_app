// lib/features/home_page/home_page.dart

import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:travel_app/core/component/crousel_slider_for_assetes.dart';
import 'package:travel_app/core/component/no_data_component.dart';
import 'package:travel_app/core/component/search_textfild.dart';
import 'package:travel_app/core/component/crousel_slider_component.dart';
import 'package:travel_app/core/component/section_component.dart';
import 'package:travel_app/core/component/shimmer_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/country_detiles/country_detiles.dart';
import 'package:travel_app/features/home_page/component/cityList.dart';
import 'package:travel_app/features/home_page/component/home_card_list.dart';
import 'package:travel_app/features/home_page/component/home_group_Trip_card.dart';
import 'package:travel_app/features/home_page/component/home_group_trip_list.dart';
import 'package:travel_app/features/home_page/controller/home_bloc.dart';
import 'package:travel_app/features/home_page/show_more_group_page.dart';
import 'package:travel_app/features/home_page/show_more_page.dart';
import 'package:travel_app/features/search_page/search_page.dart';
import 'package:travel_app/features/trip_detiles/trip_detils.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<String> images = [
    "assets/images/test1.jpg",
    "assets/images/test2.jpg",
    "assets/images/test3.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider(
      create:
          (context) =>
              HomeBloc()
                ..add(GetHomeGovernDataEvent())
                ..add(GetHomeLatestDataEvent())
                ..add(GetHomeOffersDataEvent())
                ..add(GetHomeGroupTripDataEvent()),

      child: Builder(
        builder: (context) {
          HomeBloc bloc = BlocProvider.of<HomeBloc>(context);
          return Directionality(
            textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: RefreshIndicator(
                onRefresh: () async {
                  final bloc = BlocProvider.of<HomeBloc>(context);
                  bloc.add(GetHomeGovernDataEvent());
                  bloc.add(GetHomeLatestDataEvent());
                  bloc.add(GetHomeOffersDataEvent());
                  bloc.add(GetHomeGroupTripDataEvent());
                },
                displacement: 10,
                color: mainColor,
                backgroundColor: Theme.of(context).cardColor,
                child: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: AnimationLimiter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: AnimationConfiguration.toStaggeredList(
                        duration: const Duration(milliseconds: 500),
                        childAnimationBuilder:
                            (widget) => SlideAnimation(
                              verticalOffset: 50.0,
                              child: FadeInAnimation(child: widget),
                            ),
                        children: [
                          InkWell(
                            onTap:
                                () => _navigateFade(
                                  context,
                                  SearchPage(type: 'touristic_site'),
                                ),
                            child: SearchTextfild(
                              autofocus: false,
                              enabled: false,
                            ),
                          ),
                          const SizedBox(height: 10),

                          CrouselSliderForAssetesComponent(images: images),
                          const SizedBox(height: 10),

                          SectionComponent(
                            title: localizer.translate('cities'),
                          ),
                          const SizedBox(height: 5),
                          Citylist(),

                          const SizedBox(height: 10),
                          SectionComponent(
                            title: localizer.translate('newly_add'),
                            onPressed: () {
                              if (bloc.latestSites != null) {
                                _navigateFade(
                                  context,
                                  ShowMorePage(
                                    bloc: bloc,
                                    title: localizer.translate('newly_add'),
                                    sitesType: "newly_add",
                                  ),
                                );
                              }
                            },
                          ),
                          const SizedBox(height: 5),
                          BlocBuilder<HomeBloc, HomeState>(
                            buildWhen:
                                (previous, current) =>
                                    current is GetLatestSiteErorrState ||
                                    current is GetLatestSiteLoadingState ||
                                    current is GetLatestSiteSuccessState ||
                                    current is FavoriteLoadingState ||
                                    current is FavoriteSuccessState ||
                                    current is FavoriteErorrState,
                            builder: (context, state) {
                              HomeBloc bloc = BlocProvider.of<HomeBloc>(
                                context,
                              );
                              if (state is GetLatestSiteLoadingState) {
                                return ShimmerComponent(
                                  height: screenHeight(context) * 0.36,
                                  width: screenWidth(context) * 0.45,
                                  scrollDirection: Axis.horizontal,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(16),
                                  ),
                                );
                              } else if (bloc.latestSites != null &&
                                  bloc.latestSites!.isNotEmpty) {
                                return HomeCardList(sites: bloc.latestSites!);
                              } else {
                                return NoDataComponent();
                              }
                            },
                          ),
                          const SizedBox(height: 10),
                          SectionComponent(
                            title: localizer.translate('group_trip'),
                            onPressed: () {
                              if (bloc.latestSites != null) {
                                _navigateFade(
                                  context,
                                  ShowMoreGroupPage(
                                    bloc: bloc,
                                    title: localizer.translate('group_trip'),
                                    sitesType: "group_trip",
                                  ),
                                );
                              }
                            },
                          ),
                          const SizedBox(height: 5),
                          BlocBuilder<HomeBloc, HomeState>(
                            buildWhen:
                                (previous, current) =>
                                    current is GetGroupTripLoadingState ||
                                    current is GetGroupTripErorrState ||
                                    current is GetGroupTripSuccessState ||
                                    current is FavoriteLoadingState ||
                                    current is FavoriteSuccessState ||
                                    current is FavoriteErorrState,
                            builder: (context, state) {
                              HomeBloc bloc = BlocProvider.of<HomeBloc>(
                                context,
                              );
                              if (state is GetGroupTripLoadingState) {
                                return ShimmerComponent(
                                  height: screenHeight(context) * 0.36,
                                  width: screenWidth(context) * 0.45,
                                  scrollDirection: Axis.horizontal,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(16),
                                  ),
                                );
                              } else if (bloc.groupTrip != null &&
                                  bloc.groupTrip!.isNotEmpty) {
                                return HomeGroupTripList(trip: bloc.groupTrip!);
                              } else {
                                return NoDataComponent();
                              }
                            },
                          ),

                          const SizedBox(height: 10),
                          SectionComponent(
                            title: localizer.translate('offers'),
                            onPressed: () {
                              if (bloc.latestWithOffers != null) {
                                _navigateFade(
                                  context,
                                  ShowMoreGroupPage(
                                    bloc: bloc,

                                    title: localizer.translate('offers'),
                                    sitesType: "offers",
                                  ),
                                );
                              }
                            },
                          ),
                          const SizedBox(height: 5),
                          BlocBuilder<HomeBloc, HomeState>(
                            buildWhen:
                                (previous, current) =>
                                    current
                                        is GetLatestSiteWithOffersErorrState || current is GetLatestSiteWithOffersLoadingState || current is GetLatestSiteWithOffersSuccessState || current is FavoriteLoadingState || current is FavoriteSuccessState || current is FavoriteErorrState,
                            builder: (context, state) {
                              HomeBloc bloc = BlocProvider.of<HomeBloc>(
                                context,
                              );
                              if (state
                                  is GetLatestSiteWithOffersLoadingState) {
                                return ShimmerComponent(
                                  height: screenHeight(context) * 0.36,
                                  width: screenWidth(context) * 0.45,
                                  scrollDirection: Axis.horizontal,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(16),
                                  ),
                                );
                              } else if (bloc.latestWithOffers != null &&
                                  bloc.latestWithOffers!.isNotEmpty) {
                                return HomeGroupTripList(
                                  trip: bloc.latestWithOffers!,
                                );
                              } else {
                                return NoDataComponent();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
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
