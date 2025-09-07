import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/component/text_buttom.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/core/services/cache_helper.dart';
import 'package:travel_app/features/about_us_screen/about_us_screen.dart';
import 'package:travel_app/features/challenges_page/challenges_page.dart';
import 'package:travel_app/features/edit_profile/edite_profile_screen.dart';
import 'package:travel_app/features/login_screen/login_screen.dart';
import 'package:travel_app/features/notification_page/notification_page.dart';
//import 'package:travel_app/features/paid_reservation/reservation_screen.dart';
import 'package:travel_app/features/profile_page/components/profile_card.dart';
import 'package:travel_app/features/profile_page/controller/profil_controller_bloc.dart';
import 'package:travel_app/features/profile_page/language_page.dart';
import 'package:travel_app/features/profile_page/point_page.dart';
import 'package:travel_app/features/profile_page/theme_page.dart';
import 'package:travel_app/features/reservations_screen/reservation_screen.dart';
import 'package:travel_app/features/suggestion_screen/suggestion_screen.dart';

import 'components/profile_informatiom.dart';

class ProfilePage extends StatelessWidget {
   ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider(
  create: (context) => ProfilControllerBloc()..add(GetProfilEvent())..add(GetPointEvent()),
  child: Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,


      child: Scaffold(
        appBar:  AppBarComponent(),

        body: BlocConsumer<ProfilControllerBloc, ProfilControllerState>(
          listener: (context,state){
            if(state is LogoutSuccessState)
              {
                CacheHelper.removeData(key: "token").then((value){
                  if(value){
                    navigateAndPop(context: context, page: LoginScreen());

                  }
                });
              }
          },
          buildWhen: (context,state)=>state is GetProfilLoadingState||state is GetProfilSuccessState||state is GetProfilErorrState||state is LogoutSuccessState||state is LogoutErorrState||state is LogoutLoadingState,
  builder: (context, state) {
    var bloc = BlocProvider.of<ProfilControllerBloc>(context);
     if(HeaderConstant.token==""){
       return Padding(
         padding: const EdgeInsets.all(10.0),
         child: SingleChildScrollView(
           child: Column(
             children: [

               ProfileCard(title: localizer.translate('language'),icon: Icons.language,onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>LanguagePage()));}),
               ProfileCard(title: localizer.translate('change_mode'),icon: Icons.brightness_6,onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>ThemePage()));}),

               ProfileCard(title: localizer.translate('challenges'),icon: Icons.emoji_events_outlined,onTap: (){Navigator.push(context,MaterialPageRoute(builder: (context)=>ChallengesPage()));}),

               ProfileCard(title: localizer.translate('about_us'),icon: Icons.business,onTap: (){Navigator.push(context,MaterialPageRoute(builder: (context)=>AboutUsPage()));}),


             ],
           ),
         ),
       );
     }
    if (state is GetProfilLoadingState) {
      return const Center(child: CircularProgressIndicator());
    } else if (bloc.profile!=null) {
    return SingleChildScrollView(
          child: Column(
            children: [
              if(state is LogoutLoadingState)
                SizedBox(height: 10,),
              if(state is LogoutLoadingState)
                LinearProgressIndicator(color: mainColor,),
              if(state is LogoutLoadingState)
                SizedBox(height: 10,),

              ProfileInformatiom(userProfileModel: bloc.profile!,),
              ProfileCard(title: localizer.translate('language'),icon: Icons.language,onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>LanguagePage()));}),
              ProfileCard(title: localizer.translate('change_mode'),icon: Icons.brightness_6,onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>ThemePage()));}),
              ProfileCard(title: localizer.translate('edite'),icon: Icons.edit,onTap: (){Navigator.push(context,MaterialPageRoute(builder: (context)=>EditeProfileScreen(profileModel:bloc.profile!,profilControllerBloc: bloc ,)));}),
              ProfileCard(title: localizer.translate('challenges'),icon: Icons.emoji_events_outlined,onTap: (){Navigator.push(context,MaterialPageRoute(builder: (context)=>ChallengesPage()));}),
              ProfileCard(title: localizer.translate('point'),icon: Icons.control_point,onTap: (){navigatTo(context: context, page: PointPage(bloc: bloc,));}),
              ProfileCard(title: localizer.translate('notification'),icon: Icons.notifications,onTap: (){Navigator.push(context,MaterialPageRoute(builder: (context)=>NotificationPage()));}),
              ProfileCard(title: localizer.translate('your_suggestions'),icon: Icons.lightbulb_outline,onTap: (){Navigator.push(context,MaterialPageRoute(builder: (context)=>SuggestionScreen()));}),
              ProfileCard(title: localizer.translate('about_us'),icon: Icons.business,onTap: (){Navigator.push(context,MaterialPageRoute(builder: (context)=>AboutUsPage()));}),
              ProfileCard(title:localizer.translate('log_out'),icon: Icons.logout,iconColor: Colors.red,onTap: (){
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (context) {
                    return AlertDialog(
                      title: Text("تسجيل الخروج", style: Theme.of(context).textTheme.titleSmall!.copyWith(color: mainColor)),
                      content:Text("هل انت متاكد من تسجيل الخروج", style: Theme.of(context).textTheme.bodyMedium),

                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);

                          },
                          child: Text("إغلاق", style: Theme.of(context).textTheme.bodyMedium),
                        ),
                        TextButton(child:Text("نعم", style: Theme.of(context).textTheme.bodyMedium),
                            onPressed:  () {
                          bloc.add(LogoutEvent());
                          Navigator.pop(context);

                        }),
                      ],
                    );
                  },
                );              }),

            ],
          ),
        );}
    else {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error,size: 50,color: mainColor,),
            SizedBox(height: screenHeight(context)*0.05,),
            Text("No Data",style: Theme.of(context).textTheme.titleSmall,),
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
