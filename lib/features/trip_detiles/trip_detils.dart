import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/crousel_slider_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/component/section_component.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/login_screen/login_screen.dart';
import 'package:travel_app/features/trip_detiles/component/activity_component.dart';
import 'package:travel_app/features/trip_detiles/component/details_component.dart';
import 'package:travel_app/features/trip_detiles/component/dialog_component.dart';
import 'package:travel_app/features/trip_detiles/component/hotel_component.dart';
import 'package:travel_app/features/trip_detiles/component/offers_list.dart';
import 'package:travel_app/features/trip_detiles/component/rateing_dialog.dart';
import 'package:travel_app/features/trip_detiles/component/resturant_component.dart';
import 'package:travel_app/features/trip_detiles/controller/trip_detils_bloc.dart';
import 'package:travel_app/features/trip_detiles/show_more_group_page.dart';
import 'package:travel_app/main_page/controller/main_bloc.dart';


import 'component/place_list_component.dart';

class TripDetails extends StatelessWidget {
  final List<String> images = [
    "assets/images/test1.jpg",
    "assets/images/test2.jpg",
    "assets/images/test3.jpg",
  ];

  final int pricePerPerson = 250;
 final int id;

  TripDetails({super.key,required this.id});

  @override
  Widget build(BuildContext context) {
    print(id);
    MainBloc mainBloc = BlocProvider.of<MainBloc>(context);

    final theme = Theme.of(context).textTheme;
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: BlocProvider(
  create: (context) => TripDetilsBloc()..add(GetDetailesSiteEvent(id: id)),
  child: Scaffold(
        appBar: AppBarComponent(),
        body: BlocConsumer<TripDetilsBloc, TripDetilsState>(
          buildWhen: (previous,current)=>current is GetDetailesSiteLoadingState||current is GetDetailesSiteErrorState||current is GetDetailesSiteSuccessState,
listener:(state,context){
  if(state is SendRatingSuccessState) {
    showToast(msg: "Done", state: ToastState.SUCCESS);
  }
  if(state is SendRatingErrorState) {
    showToast(msg: "لقد قيمت الموقع سابقا", state: ToastState.SUCCESS);
  }
} ,
          builder: (context, state) {
    TripDetilsBloc bloc = BlocProvider.of<TripDetilsBloc>(context);
    if(state is GetDetailesSiteLoadingState){
      return Center(child: CircularProgressIndicator(color: mainColor,),);
    }else if(bloc.site!=null){
    return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CrouselSliderComponent(images: bloc.site?.galleryUrls??[]),

              const SizedBox(height: 20),
              DetailsComponent(
                title: "${bloc.site?.name}",
                rate: "${bloc.site?.averageRating}",
                discription: '${bloc.site?.description}',
              ),
              if(HeaderConstant.token!=null&&HeaderConstant.token!='')

                const SizedBox(height: 10),
              if(HeaderConstant.token!=null&&HeaderConstant.token!='')
                ButtomComponent(
                  text: localizer.translate("rate_the_site"),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => RatingDialog(siteId: id,bloc: bloc,),
                    );
                  },
                ),

              const SizedBox(height: 10),
              ActivityComponent(),
              const SizedBox(height: 10),

              const SizedBox(height: 10),
              HotelComponent(),
              const SizedBox(height: 10),
              ResturantComponent(),
              const SizedBox(height: 10),

              SectionComponent(title: localizer.translate('group_trip'),onPressed: (){
  navigatTo(context: context, page: ShowMoreGroupPage(id: id, title: localizer.translate('group_trip'), sitesType: 'group_trip', bloc: bloc,));
},),
              SizedBox(height: 5,),
              OffersList(isCountry: false,),
              const SizedBox(height: 10),


              // Container(
              //   width: double.infinity,
              //   child: ButtomComponent(
              //     text: localizer.translate('join_now'),
              //     onPressed: () {
              //       if(HeaderConstant.token==null||HeaderConstant.token=='')
              //         navigateAndPop(context: context, page: LoginScreen());
              //         showDialog(
              //         context: context,
              //         builder:
              //             (context) =>
              //             DialogComponent(pricePerPerson: pricePerPerson),
              //       );
              //     },
              //   ),
              // ),
              //
              // const SizedBox(height: 15),
            ],
          ),
        );
  }
    else
    {
      return Center(
        child: Column(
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
        ),
      );
    }
    },
),
      ),
),
    );
  }
}
