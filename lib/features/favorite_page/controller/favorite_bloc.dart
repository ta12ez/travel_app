import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/favorite_page/model/favorite_group_trip_model.dart';
import 'package:travel_app/features/favorite_page/model/favorite_touristic_site_model.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  FavoriteBloc() : super(FavoriteInitial()) {
    on<GetGroupTripEvent>(_getFavoriteGroupTrip);
    on<GetTouristicSiteEvent>(_getFavoriteSite);
    on<FavoriteSiteEvent>(_favoriteSite);
    on<FavoriteGroupTripEvent>(_favoriteGroupTrip);
  }
  List<FavoriteTouristicSiteModel>? touristicSite;
  FutureOr<void> _getFavoriteSite(
    GetTouristicSiteEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    if (HeaderConstant.token == "") {
    } else {
      emit(GetTouristicSiteLoadingState());
      try {
        final response = await DioHelper.getData(
          url: ApiConstance.getFavorite,
          token: HeaderConstant.token,
          data: {"type": "touristic_site"},
        );

        if (response.statusCode == 200 && response.data["ids"] != null) {
          final List<dynamic> data = response.data["ids"];
          print("latest1:2");
          touristicSite =
              data.map((e) => FavoriteTouristicSiteModel.fromJson(e)).toList();

          emit(GetTouristicSiteSuccessState());
        } else {
          print("exciption");
          emit(GetTouristicSiteErorrState(massege: "فشل في تحميل المفضلة"));
        }
      } catch (e) {
        print(e.toString());
        emit(
          GetTouristicSiteErorrState(massege: "حدث خطأ أثناء جلب البيانات: $e"),
        );
      }
    }
  }

  List<FavoriteGroupTripModel>? groupTrip;
  FutureOr<void> _getFavoriteGroupTrip(
    GetGroupTripEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    print("token:${HeaderConstant.token}");
    if (HeaderConstant.token == "") {
    } else {
      print("ff");
      emit(GetGroupTripLoadingState());
      try {
        final response = await DioHelper.getData(
          url: ApiConstance.getFavorite,
          token: HeaderConstant.token,
          data: {"type": "group_trip"},
        );

        if (response.statusCode == 200 && response.data["ids"] != null) {
          final List<dynamic> data = response.data["ids"];
          print("latest:1");
          groupTrip =
              data.map((e) => FavoriteGroupTripModel.fromJson(e)).toList();

          emit(GetGroupTripSuccessState());
        } else {
          emit(GetGroupTripErorrState(massege: "فشل في تحميل التحديات"));
        }
      } catch (e) {
        print(e.toString());
        emit(GetGroupTripErorrState(massege: "حدث خطأ أثناء جلب البيانات: $e"));
      }
    }
  }

  FutureOr<void> _favoriteSite(
    FavoriteSiteEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(FavoriteLoadingState());

    try {
      final response = await DioHelper.postData(
        url: ApiConstance.favoriteSite,
        token: HeaderConstant.token,
        data: {"type": "touristic_site", "id": "${event.id}"},
      );

      if (response.statusCode == 200) {
        touristicSite?.removeWhere((e) => e.id == event.id);
        emit(FavoriteSuccessState());
      } else {
        // إرجاع التغيير إذا فشل الطلب
        emit(FavoriteErorrState(massege: "فشل إرسال التقييم"));
      }
    } catch (e) {
      emit(FavoriteErorrState(massege: e.toString()));
    }
  }

  FutureOr<void> _favoriteGroupTrip(
    FavoriteGroupTripEvent event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(FavoriteGroupTripLoadingState());

    try {
      final response = await DioHelper.postData(
        url: ApiConstance.favoriteSite,
        token: HeaderConstant.token,
        data: {"type": "group_trip", "id": "${event.id}"},
      );

      if (response.statusCode == 200) {
        print("ss");
        groupTrip?.removeWhere((e) => e.id == event.id);
        emit(FavoriteGroupTripSuccessState());
      } else {
        emit(FavoriteGroupTripErorrState(massege: "فشل إرسال التقييم"));
      }
    } catch (e) {
      emit(FavoriteGroupTripErorrState(massege: e.toString()));
    }
  }
}
