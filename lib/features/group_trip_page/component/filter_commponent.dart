import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/group_trip_page/component/bottom_sheet.dart';
import 'package:travel_app/features/group_trip_page/component/filter_button.dart';
import 'package:travel_app/features/group_trip_page/controller/group_trip_bloc.dart';
import 'package:travel_app/features/group_trip_page/model/groupTripModel.dart';


class FilterCommponent extends StatelessWidget {
  const FilterCommponent({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);

    return BlocBuilder<GroupTripBloc, GroupTripState>(
      builder: (context, state) {
        GroupTripBloc bloc = BlocProvider.of<GroupTripBloc>(context);
        final act = bloc.attachmentsFilter;
        final minP = bloc.minPrice;
        final maxP = bloc.maxPrice;
        final rt = bloc.minRating;

        final selAttachment = act != null;
        final selPrice = minP != null && maxP != null;
        final selRating = rt != null;

        final List<Attachment> attachments = bloc.attachment??[];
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
                  label: localizer.translate('attachment'),
                  sel: selAttachment,
                  onTap: () async {
                    if (selAttachment) {
                      bloc.add(FilterTripsByActivityEvent(act!));
                    } else {
                      final chosen = await showAttachmentBottomSheet(context, attachments);
                      if (chosen != null) bloc.add(FilterTripsByActivityEvent(chosen));
                    }
                  }),
              SizedBox(width: screenWidth(context) * 0.01),
              FilterButton(
                  label: localizer.translate('price'),
                  sel: selPrice,
                  onTap: () async {
                    if (selPrice) {
                      bloc.add(FilterTripsByRangePriceEvent(minP!, maxP!));
                    } else {
                      final range = await showPriceBottomSheet(context);
                      if (range != null) bloc.add(FilterTripsByRangePriceEvent(range.start, range.end));
                    }
                  }),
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
              SizedBox(width: screenWidth(context) * 0.01),
              FilterButton(

                  label: localizer.translate('offers'),
                  sel: bloc.offirFilter,
                  onTap: () {
                    bloc.add(FilterTripsByOffersEvent(!bloc.offirFilter));
                  }),
              SizedBox(width: screenWidth(context) * 0.01),
            ],
          ),
        );
      },
    );
  }
}
