import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/text_buttom.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/login_screen/login_screen.dart';
import 'package:travel_app/main_page/component/buttom_navigator_bar_component.dart';
import 'package:travel_app/main_page/controller/main_bloc.dart';
import 'package:travel_app/features/notification_page/notification_page.dart';
import 'package:travel_app/features/profile_page/profile_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {

   MainBloc bloc= BlocProvider.of<MainBloc>(context);
   bloc.add(GetUnReadNotificationEvent());
   final localizer = AppLocalizations.of(context);
   final isArabic = Localizations.localeOf(context).languageCode == 'ar';

   Color activeColor = Color(0xFF009FDB);
    return Directionality(
      textDirection:isArabic? TextDirection.rtl:TextDirection.ltr,
      child: Scaffold(
        appBar:AppBarComponent(
          actions: [
            if(HeaderConstant.token=="")
              TextButtonComponent(onPressed: () { Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreen())); }, text: localizer.translate("login"),),
            if (HeaderConstant.token != "")
              BlocBuilder<MainBloc, MainState>(
                builder: (context, state) {
                  final unread = bloc.unreadCount;

                  return InkWell(
                    onTap: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => NotificationPage()),
                      );
                    },
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [

                        IconButton(
                        onPressed: ()  {

                    },
                    icon: Icon(Icons.notifications, color: mainColor),
                    ),
                        if (unread != null && unread > 0)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),

                              child: Center(
                                child: Text(
                                  unread > 99 ? '+99' : '$unread',
                                  style:Theme.of(context).textTheme.labelSmall!.copyWith(color: whitColor,fontSize: 10) ,

                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),

            IconButton(
              onPressed: () {Navigator.push(context,MaterialPageRoute(builder: (context)=>ProfilePage()));},
              icon: Icon(Icons.person, color: mainColor),
            ),
            // IconButton(
            //   onPressed: () {bloc.add(ChangeLanguageEvent(locale: bloc.locale));},
            //   icon: Icon(Icons.add, color: mainColor),
            // ),
          ],
        ),

        body: BlocBuilder<MainBloc, MainState>(
        builder: (context, state) {
      return bloc.bottomScreens[bloc.index];
        },
      ),
        bottomNavigationBar: CustomBottomNav(),

      ),
    );
  }
}
