import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/country_detiles/component/bottom_sheet.dart';
import 'package:travel_app/features/country_detiles/component/filter_button.dart';
import 'package:travel_app/features/country_detiles/controller/contry_detiales_bloc.dart';
import 'package:travel_app/features/country_detiles/controller/show_more_trip_bloc.dart';
import 'package:travel_app/features/country_detiles/model/contry_ditailes_model.dart';

class FilterCommponent extends StatelessWidget {
  const FilterCommponent({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);

    return BlocBuilder<ContryDetialesBloc, ContryDetialesState>(
      builder: (context, state) {
        ContryDetialesBloc bloc = BlocProvider.of<ContryDetialesBloc>(context);
        final act = bloc.activityFilter;
        final minP = bloc.minPrice;
        final maxP = bloc.maxPrice;
        final rt = bloc.minRating;

        final selActivity = act != null;
        final selPrice = minP != null && maxP != null;
        final selRating = rt != null;

        final List<ActivityModel> activities = bloc.activitis??[];
        final List<double> ratings = bloc.rating??[];

        return Container(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              FilterButton(
                  label: localizer.translate('all'),
                  sel: false,
                  onTap: () => bloc.add(AllFilterEvent())),
              SizedBox(width: screenWidth(context) * 0.01),
              FilterButton(
                  label: localizer.translate('activity'),
                  sel: selActivity,
                  onTap: () async {
                    if (selActivity) {
                      bloc.add(FilterTripsByActivityEvent(act!));
                    } else {
                      final chosen = await showActivityBottomSheet(context, activities);
                      if (chosen != null) bloc.add(FilterTripsByActivityEvent(chosen));
                    }
                  }),
              // SizedBox(width: screenWidth(context) * 0.01),
              // FilterButton(
              //     label: localizer.translate('price'),
              //     sel: selPrice,
              //     onTap: () async {
              //       if (selPrice) {
              //         bloc.add(FilterTripsByRangePriceEvent(minP!, maxP!));
              //       } else {
              //         final range = await showPriceBottomSheet(context);
              //         if (range != null) bloc.add(FilterTripsByRangePriceEvent(range.start, range.end));
              //       }
              //     }),
              SizedBox(width: screenWidth(context) * 0.01),
              FilterButton(
                  label: localizer.translate('rate'),
                  sel: selRating,
                  onTap: () async {
                    if (selRating) {
                      bloc.add(FilterTripsByRatingEvent(rt!));
                    } else {
                      final r = await showRatingBottomSheet(context, ratings);
                      if (r != null) bloc.add(FilterTripsByRatingEvent(r));
                    }
                  }),
              // SizedBox(width: screenWidth(context) * 0.01),
              // FilterButton(
              //     label: localizer.translate('offers'),
              //     sel: bloc.offirFilter, // لم يتم ربط فلتر العروض هنا
              //     onTap: () {
              //       bloc.add(FilterTripsByOffersEvent(!bloc.offirFilter));
              //     }),
              SizedBox(width: screenWidth(context) * 0.01),
            ],
          ),
        );
      },
    );
  }
}
