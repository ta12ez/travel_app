import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/crousel_slider_component.dart';
import 'package:travel_app/core/component/search_textfild.dart';
import 'package:travel_app/core/component/section_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/country_detiles/component/details.dart';
import 'package:travel_app/features/country_detiles/component/filter_commponent.dart';
import 'package:travel_app/features/country_detiles/component/trip_list.dart';
import 'package:travel_app/features/country_detiles/controller/contry_detiales_bloc.dart';
import 'package:travel_app/features/country_detiles/controller/show_more_trip_bloc.dart';
import 'package:travel_app/features/search_page/search_page.dart';

class CountryDetiles extends StatelessWidget {
  final int id;
  CountryDetiles({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider(
      create: (context) => ContryDetialesBloc()..add(GetCountryDitailesEvent(id: id)),
      child: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar:  AppBarComponent(),
          body: Padding(
            padding: const EdgeInsets.all(10.0),
            child:BlocBuilder<ContryDetialesBloc, ContryDetialesState>(
              builder: (context, state) {
                ContryDetialesBloc bloc = BlocProvider.of<ContryDetialesBloc>(context);
                if (state is GetContryDetialesLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (bloc.governorateModel!=null) {

                  return  RefreshIndicator(
                    onRefresh: () async {
                      bloc.add(GetCountryDitailesEvent(id: id));
                    },
                    displacement: 10,
                    color: mainColor,
                    backgroundColor: Theme.of(context).cardColor,
                    child: SingleChildScrollView(
                      child: AnimatedOpacity(
                        opacity: 1,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeIn,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            CrouselSliderComponent(images: bloc.governorateModel?.galleryUrls??[]),
                            const SizedBox(height: 20),
                            if (bloc.governorateModel != null)
                              Details(title: bloc.governorateModel!.name??'', description: bloc.governorateModel!.description??''),

                            const SizedBox(height: 20),
                            SectionComponent(title: localizer.translate('tourist_areas')),
                            const SizedBox(height: 20),
                            InkWell(
                              onTap: () => _navigateFade(context, SearchPage(type: 'touristic_site',)),
                              child:  SearchTextfild(autofocus: false, enabled: false),
                            ),
                            const SizedBox(height: 20),
                            const FilterCommponent(),

                            const SizedBox(height: 10),
                            const TripList(),
                          ],
                        ),
                      ),
                    ),
                  );
                } else {
                  return Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 40, color: mainColor),
                        Text(
                          "No data",
                          style: Theme.of(
                            context,
                          ).textTheme.titleSmall?.copyWith(color: mainColor),
                        ),
                      ],
                    ),
                  );
                }

              },
            ),


          ),
        ),
      ),
    );
  }

  void _navigateFade(BuildContext context, Widget page) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }
}
