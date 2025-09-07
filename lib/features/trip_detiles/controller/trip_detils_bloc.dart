import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/trip_detiles/model/ditailes_site_model.dart';
import 'package:travel_app/features/trip_detiles/model/site_detailes_model.dart';

part 'trip_detils_event.dart';
part 'trip_detils_state.dart';

class TripDetilsBloc extends Bloc<TripDetilsEvent, TripDetilsState> {
  TripDetilsBloc() : super(TripDetilsInitial()) {
    on<ChangeRestourantVisabiltyEvent>(_changeRestourantVisabilty);
    on<ChangeHotileVisabiltyEvent>(_changeHotileVisabilty);
    on<ChangeActivityVisabiltyEvent>(_changeActivityVisabilty);
    on<GetDetailesSiteEvent>(_getDetailesSite);
//on<GetHomeOffersDataEvent>(_getLatestSiteWithOffers);
    on<SendRatingEvent>(_onSendRating);
    //on<FavoriteSiteEvent>(_favoriteSite);

  }
  bool risturantVisabilty = false;

  FutureOr<void> _changeRestourantVisabilty(
      ChangeRestourantVisabiltyEvent event, Emitter<TripDetilsState>emit) {
    risturantVisabilty = !risturantVisabilty;
    emit(ChangeRestourantVisabiltyState(isVisabilty: risturantVisabilty));
  }

  bool hotileVisabilty = false;

  FutureOr<void> _changeHotileVisabilty(
      ChangeHotileVisabiltyEvent event, Emitter<TripDetilsState>emit) {
    hotileVisabilty = !hotileVisabilty;
    emit(ChangeHotileVisabiltyState(isVisabilty: hotileVisabilty));
  }

  bool activityVisabilty = false;

  FutureOr<void> _changeActivityVisabilty(
      ChangeActivityVisabiltyEvent event, Emitter<TripDetilsState>emit) {
    activityVisabilty = !activityVisabilty;
    emit(ChangeActivityVisabiltyState(isVisabilty: activityVisabilty));
  }
  SiteDetailesModel? site;
  List<GroupTrip>? trips;
  FutureOr<void> _getDetailesSite(GetDetailesSiteEvent event, Emitter<TripDetilsState> emit) async {
    emit(GetDetailesSiteLoadingState());
    print(1);
    try {
      final response = await DioHelper.getData(url: ApiConstance.getSiteDetailes(event.id),token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data["data"] != null) {
        final dynamic data = response.data["data"];
        print("latest:${data}");
site =SiteDetailesModel.fromJson(data);
trips = site?.groupTrips??[];
print(site!.restaurants.first);
        print(site!.hotels.first);

        emit(GetDetailesSiteSuccessState(site: site!));
      } else {
        emit(GetDetailesSiteErrorState(message: "فشل في تحميل التحديات"));
      }
    } catch (e) {
      print(e.toString());
      emit(GetDetailesSiteErrorState(message: "حدث خطأ أثناء جلب البيانات: $e"));
    }
  }
  // List<DitailesSiteModelSiteModel>? latestWithOffers;
  //
  // FutureOr<void> _getLatestSiteWithOffers(GetHomeOffersDataEvent event, Emitter<TripDetilsState> emit) async {
  //   emit(GetLatestSiteWithOffersLoadingState());
  //   print(2);
  //
  //   try {
  //     final response = await DioHelper.getData(url: ApiConstance.getLatestSiteWithOffers,token: HeaderConstant.token);
  //
  //     if (response.statusCode == 200 && response.data["data"] != null) {
  //       final List<dynamic> data = response.data["data"]["original"]["data"];
  //       latestWithOffers = data.map((e)=>DitailesSiteModelSiteModel.fromJson(e)).toList();
  //       //  List<ChallengeModel> challenges = data.map((e) => ChallengeModel.fromJson(e)).toList();
  //       print("challenges: ${response.data}");
  //       emit(GetLatestSiteWithOffersSuccessState(latestSitesWithDiscount: latestWithOffers??[]));
  //     } else {
  //       emit(GetLatestSiteWithOffersErorrState(massege: "فشل في تحميل التحديات"));
  //     }
  //   } catch (e) {
  //     print(e.toString());
  //
  //     emit(GetLatestSiteWithOffersErorrState(massege: "حدث خطأ أثناء جلب البيانات: $e"));
  //   }
  // }
  Future<void> _onSendRating(SendRatingEvent event, Emitter<TripDetilsState> emit) async {
    emit(SendRatingLoadingState());
  print("rat");
  print(event.rating);
  print(event.siteId);
    try {
      print(HeaderConstant.token);
      final response = await DioHelper.postData(
        url: ApiConstance.rateTrip,
        token: HeaderConstant.token,
        data: {
          "tourist_site_id": "${event.siteId}",
          "rate": "${event.rating}",
        },
      );

      if (response.statusCode == 200) {
        print("ss");
        showToast(msg: "تم ارسال التقييم بنجاح", state: ToastState.SUCCESS);
        emit(SendRatingSuccessState());
      } else {
        print("s");
        emit(SendRatingErrorState(error: "فشل إرسال التقييم"));
      }
    } catch (e) {
      print(e.toString());

      emit(SendRatingErrorState(error: e.toString()));
    }
  }
  // FutureOr<void> _favoriteSite(FavoriteSiteEvent event, Emitter<TripDetilsState> emit) async {
  //   // تحديث القوائم بطريقة صحيحة
  //   _revertFavoriteChange(event.id);
  //
  //   emit(FavoriteLoadingState());
  //
  //   try {
  //     final response = await DioHelper.postData(
  //       url: ApiConstance.favoriteSite,
  //       token: HeaderConstant.token,
  //       data: {
  //         "type": "group_trip",
  //         "id": "${event.id}",
  //       },
  //     );
  //
  //     if (response.statusCode == 200) {
  //       print("ss");
  //
  //       emit(FavoriteSuccessState());
  //     } else {
  //       // إرجاع التغيير إذا فشل الطلب
  //       _revertFavoriteChange(event.id);
  //       emit(FavoriteErorrState(massege: "فشل إرسال التقييم"));
  //     }
  //   } catch (e) {
  //     _revertFavoriteChange(event.id);
  //     emit(FavoriteErorrState(massege: e.toString()));
  //   }
  // }
  //
  // void _revertFavoriteChange(int id) {
  //   //if(site.)
  //  // site = site.copyWith()
  //   // if(site?.id==id){
  //   //   if(site!. ==null){
  //   //     print("1");
  //   //     return e.copyWith(favoriteId: 1);
  //   //   }else{
  //   //     print("2");
  //   //     return e.copyWith(favoriteId:  null );
  //   //
  //   //   }    }
  //   // trips = trips!.map((e) {
  //   //   if (e.id == id) {
  //   //     print("id:${e.favoriteId}");
  //   //     if(e.favoriteId ==null){
  //   //       print("1");
  //   //       return e.copyWith(favoriteId: 1);
  //   //     }else{
  //   //       print("2");
  //   //       return e.copyWith(favoriteId:  null );
  //   //
  //   //     }
  //   //   }
  //   //   return e;
  //   // }).toList();
  // }

}