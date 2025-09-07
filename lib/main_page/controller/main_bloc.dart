import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/core/services/cache_helper.dart';
import 'package:travel_app/features/challenges_page/challenges_page.dart';
import 'package:travel_app/features/favorite_page/favorite_page.dart';
import 'package:travel_app/features/group_trip_page/group_trip.dart';
import 'package:travel_app/features/home_page/home_page.dart';
import 'package:travel_app/features/reservations_screen/reservation_screen.dart';

part 'main_event.dart';
part 'main_state.dart';

class MainBloc extends Bloc<MainEvent, MainState> {
  MainBloc() : super(MainInitial()) {
    on<ChangeNaveBarEvent>(_changeNaveagateBar);
    on<ChangeLanguageEvent>(_changeLanguage);
    on<ChangeThemeEvent>(_changeTheme);
    on<GetUnReadNotificationEvent>(_getNotification);
  }
  List<Widget> bottomScreens =[
    HomePage(),
    FavoritePage(),
    //ChallengesPage(),
    GroupTrip(),
    ReservationScreen(),

  ];
  int index = 0;
  FutureOr<void> _changeNaveagateBar (ChangeNaveBarEvent event,Emitter<MainState>emit){
    index = event.page;
    emit(ChangeNaveBarState(page: index));
  }
  Locale locale=CacheHelper.getData(key: 'language')!=null? Locale(CacheHelper.getData(key: 'language')): Locale('en');
  FutureOr<void> _changeLanguage (ChangeLanguageEvent event,Emitter<MainState>emit)async{
  locale = event.locale;
 await CacheHelper.saveData(key: "language", value: locale.languageCode).then((value){
    emit(ChangeLanguageState(locale: locale));

  });
    // if(locale.languageCode == 'ar'){
    //   locale = Locale('en');
    // }else{
    //   locale = Locale('ar');
    // }
  }
 ThemeMode appThemeMode = CacheHelper.getData(key: "appThemeMode")!=null?CacheHelper.getData(key: "appThemeMode")=='dark'?ThemeMode.dark:ThemeMode.light:ThemeMode.light;
  FutureOr<void> _changeTheme(ChangeThemeEvent event, Emitter<MainState> emit) async{
    appThemeMode = event.themeMode;
   await CacheHelper.saveData(key: "appThemeMode", value:appThemeMode.name ).then((value){
      emit(ChangeThemeState(themeMode: appThemeMode));

    });
  }
   int? unreadCount;
  FutureOr<void> _getNotification(GetUnReadNotificationEvent event, Emitter<MainState> emit) async {
    if (HeaderConstant.token == "") {
      print("no token");
    }
    else {
      emit(GetUnReadNotificationLoadingState());
      print(2);

      try {
        final response = await DioHelper.getData(
            url: ApiConstance.index, token: HeaderConstant.token);

        if (response.statusCode == 200 && response.data != null) {
          final List<dynamic> data = response.data;
          unreadCount = data
              .where((e) => e['is_read'] == false||e['is_read'] == 0)
              .length;
          print("noti: ${response.data}");
          emit(GetUnReadNotificationSuccessState(
              unReadNotifications: unreadCount ?? 0));
        } else {
          emit(GetUnReadNotificationErrorState());
        }
      } catch (e) {
        print(e.toString());

        emit(GetUnReadNotificationErrorState());
      }
    }
  }
}
