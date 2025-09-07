import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/crousel_slider_component.dart';
import 'package:travel_app/core/component/section_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/group_trip_details_screen/components/attachment_list.dart';
import 'package:travel_app/features/group_trip_details_screen/components/group_trip_details_component.dart';
import 'package:travel_app/features/group_trip_details_screen/components/group_trip_dialog_component.dart';
import 'package:travel_app/features/group_trip_details_screen/components/rateing_dialog.dart';
import 'package:travel_app/features/group_trip_details_screen/components/trip_info_title.dart';
import 'package:travel_app/features/group_trip_details_screen/controller/group_trip_detailes_bloc.dart';

class GroupTripDetails extends StatelessWidget {
  final int id;
  GroupTripDetails({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,

      child: BlocProvider(
        create:
            (context) =>
                GroupTripDetailesBloc()..add(GetGroupTripEvent(id: id)),
        child: Scaffold(
          appBar:  AppBarComponent(),
          body: BlocBuilder<GroupTripDetailesBloc, GroupTripDetailesState>(
            builder: (context, state) {
              GroupTripDetailesBloc bloc =
                  BlocProvider.of<GroupTripDetailesBloc>(context);
              return RefreshIndicator(
                onRefresh: () async {
                  bloc.add(GetGroupTripEvent(id: id));
                },
                displacement: 10,
                color: mainColor,
                backgroundColor: Theme.of(context).cardColor,
                child: BlocBuilder<
                  GroupTripDetailesBloc,
                  GroupTripDetailesState
                >(
                  builder: (context, state) {
                    if (state is GetGroupTripsLoadingState) {
                      return Center(
                        child: CircularProgressIndicator(color: mainColor),
                      );
                    } else if (bloc.groupTripDetailesModel != null) {
                      return Column(
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    children: [
                                      CrouselSliderComponent(
                                        images:
                                            bloc.groupTripDetailesModel?.galleryUrls ??
                                            [],
                                      ),
                              Positioned(
                                top: 0,
                                left: 0,
                                child: IconButton(
                                  constraints: BoxConstraints(),
                                  padding: EdgeInsets.zero,
                                  icon: CircleAvatar(
                                    backgroundColor: whitColor,

                                    radius: 20,
                                    child: Icon(
                                      bloc.groupTripDetailesModel!.favoriteId == null
                                          ? Icons.favorite_border_outlined
                                          : Icons.favorite,
                                      color: Colors.red,
                                      size: 20,
                                    ),
                                  ),
                                  onPressed: () {
                                    bloc.add(FavoriteSiteEvent(id: bloc.groupTripDetailesModel!.id!));
                                  },
                                ),
                              ),

                                    ],
                                  ),

                                  const SizedBox(height: 20),
                                  GroupTripDetailsComponent(
                                    cost: "${bloc.groupTripDetailesModel?.cost}",
                                    discount: bloc.groupTripDetailesModel?.discountPercentage,
                                    title:
                                        '${bloc.groupTripDetailesModel?.destinationName}',
                                    rate:
                                        '${bloc.groupTripDetailesModel?.averageRating}',
                                    pricePerPerson:
                                        '${bloc.groupTripDetailesModel?.cost}',
                                    discription:
                                        '${bloc.groupTripDetailesModel?.details}',
                                  ),

                                  const SizedBox(height: 20),

                                  // 🗓️ معلومات الرحلة
                                  // TripInfoTitle(title: localizer.translate('registration_period'),value:  "${}",icon:  Icons.calendar_month),
                                //  if(bloc.groupTripDetailesModel?.discountPercentage!=0&&bloc.groupTripDetailesModel?.discountPercentage!=null)
                                  //  TripInfoTitle(title:localizer.translate('offer'),value:  "${bloc.groupTripDetailesModel?.discountPercentage}%",icon:Icons.local_offer),

                                  TripInfoTitle(
                                    title: localizer.translate(
                                      'number_of_people_allowed',
                                    ),
                                    value:
                                        "${bloc.groupTripDetailesModel?.numberOfPeople}",
                                    icon: Icons.group,
                                  ),
                                  TripInfoTitle(
                                    title: localizer.translate(
                                      'start_registration',
                                    ),
                                    value:
                                    "${bloc.groupTripDetailesModel?.startTime}",
                                    icon:  Icons.calendar_month,
                                  ),
                                  TripInfoTitle(
                                    title: localizer.translate(
                                      'end_registration',
                                    ),
                                    value:
                                    "${bloc.groupTripDetailesModel?.endTime}",
                                    icon: Icons.calendar_month,
                                  ),

                                  const SizedBox(height: 24),

                                  if(HeaderConstant.token!="")
                                  ButtomComponent(
                                    text: localizer.translate("rate_the_trip"), // يمكنك ترجمته
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (_) => RatingDialog(siteId: id,bloc: bloc,),
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 10),
                                  const SizedBox(height: 30),
                                  SectionComponent(
                                    title: localizer.translate(
                                      'available_attachments',
                                    ),
                                  ),

                                  const SizedBox(height: 10),
                                  AttachmentList(),
                                  const SizedBox(height: 24),
                                  Divider(height: 1),


                                  const SizedBox(height: 24),


                                  // زر الانضمام
                                ],
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Container(
                              width: double.infinity,
                              child: ButtomComponent(
                                text: localizer.translate('join_now'),
                                onPressed: () {
                                  bloc.add(CalculatePriceEvent());
                                  showDialog(
                                    context: context,
                                    builder:
                                        (context) => GroupTripDialogComponent(
                                      bloc:
                                      bloc,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      );
                    } else {
                      return Center(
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
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(color: mainColor),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
