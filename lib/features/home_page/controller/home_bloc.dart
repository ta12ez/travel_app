import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/home_page/model/governorates_model.dart';
import 'package:travel_app/features/home_page/model/home_group_trip.dart';
import 'package:travel_app/features/home_page/model/site_model.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
on<GetHomeGovernDataEvent>(_getGovernorates);
on<GetHomeLatestDataEvent>(_getLatestSite);
on<GetHomeOffersDataEvent>(_getLatestSiteWithOffers);
on<GetHomeGroupTripDataEvent>(_getGroupTrips);
on<FavoriteGroupTripEvent>(_favoriteGroupTrip);
on<FavoriteSiteEvent>(_favoriteSite);
  }
List<GovernorateModel>?  allGovernorates;
  FutureOr<void> _getGovernorates(GetHomeGovernDataEvent event, Emitter<HomeState> emit) async {
    emit(GetAllGovernorateLoadingState());

    try {
      final response = await DioHelper.getData(url: ApiConstance.getHomeGovernorates,token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> data = response.data["data"];
        print("gov:$data");
        print("Type of data: ${response.data["data"].runtimeType}");
        allGovernorates=data.map((e)=>GovernorateModel.fromJson(e)).toList();
        print(allGovernorates!.first.id);
        emit(GetAllGovernorateSuccessState(governorates: allGovernorates??[]));
      } else {
        emit(GetAllGovernorateErorrState(massege: "فشل في تحميل التحديات"));
      }
    } catch (e) {
      print(e.toString());
      emit(GetAllGovernorateErorrState(massege: "حدث خطأ أثناء جلب البيانات: $e"));
    }
  }
List<SiteModel>? latestSites;
  FutureOr<void> _getLatestSite(GetHomeLatestDataEvent event, Emitter<HomeState> emit) async {
    emit(GetLatestSiteLoadingState());
print(1);
    try {
      final response = await DioHelper.getData(url: ApiConstance.getLatestSite,token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data["data"] != null) {
        final List<dynamic> data = response.data["data"]["original"]["data"];
        print("latest:${data.first}");
        latestSites=data.map((e)=>SiteModel.fromJson(e)).toList();

        emit(GetLatestSiteSuccessState(latestSites: latestSites??[]));
      } else {
        emit(GetLatestSiteErorrState(massege: "فشل في تحميل التحديات"));
      }
    } catch (e) {
      print(e.toString());
      emit(GetLatestSiteErorrState(massege: "حدث خطأ أثناء جلب البيانات: $e"));
    }
  }
List<HomeGroupTrip>? latestWithOffers;
  FutureOr<void> _getLatestSiteWithOffers(GetHomeOffersDataEvent event, Emitter<HomeState> emit) async {
    emit(GetLatestSiteWithOffersLoadingState());
    print(2);

    try {
      final response = await DioHelper.getData(url: ApiConstance.getLatestSiteWithOffers,token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data["data"] != null) {
        final List<dynamic> data = response.data["data"]["original"]["data"];
            latestWithOffers = data.map((e)=>HomeGroupTrip.fromJson(e)).toList();
        //  List<ChallengeModel> challenges = data.map((e) => ChallengeModel.fromJson(e)).toList();
        print("challenges: ${response.data}");
        emit(GetLatestSiteWithOffersSuccessState(latestSitesWithDiscount: latestWithOffers??[]));
      } else {
        emit(GetLatestSiteWithOffersErorrState(massege: "فشل في تحميل التحديات"));
      }
    } catch (e) {
      print(e.toString());

      emit(GetLatestSiteWithOffersErorrState(massege: "حدث خطأ أثناء جلب البيانات: $e"));
    }
  }
  List<HomeGroupTrip>? groupTrip;

  FutureOr<void> _getGroupTrips(GetHomeGroupTripDataEvent event, Emitter<HomeState> emit) async {
    emit(GetGroupTripLoadingState());
    print(2);

    try {
      final response = await DioHelper.getData(url: ApiConstance.getLatestGroup,token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data["data"] != null) {
        final List<dynamic> data = response.data["data"]["original"]["data"];
        groupTrip = data.map((e)=>HomeGroupTrip.fromJson(e)).toList();
        //  List<ChallengeModel> challenges = data.map((e) => ChallengeModel.fromJson(e)).toList();
        print("challenges: ${response.data}");
        emit(GetGroupTripSuccessState(groupTrips: groupTrip??[]));
      } else {
        emit(GetGroupTripErorrState(massege: "فشل في تحميل التحديات"));
      }
    } catch (e) {
      print(e.toString());

      emit(GetGroupTripErorrState(massege: "حدث خطأ أثناء جلب البيانات: $e"));
    }
  }

  FutureOr<void> _favoriteSite(FavoriteSiteEvent event, Emitter<HomeState> emit) async {
    // تحديث القوائم بطريقة صحيحة
    _revertFavoriteChange(event.id);
    // latestSites = latestSites!.map((e) {
    //   if (e.id == event.id) {
    //     return e.copyWith(favoriteId: e.favoriteId == null ? 1 : null);
    //   }
    //   return e;
    // }).toList();
    //
    // latestWithOffers = latestWithOffers!.map((e) {
    //   if (e.id == event.id) {
    //     return e.copyWith(favoriteId: e.favoriteId == null ? 1 : null);
    //   }
    //   return e;
    // }).toList();
    emit(FavoriteLoadingState());

    try {
      final response = await DioHelper.postData(
        url: ApiConstance.favoriteSite,
        token: HeaderConstant.token,
        data: {
          "type": "touristic_site",
          "id": "${event.id}",
        },
      );

      if (response.statusCode == 200) {
        print("ss");

        emit(FavoriteSuccessState());
      } else {
        // إرجاع التغيير إذا فشل الطلب
        _revertFavoriteChange(event.id);
        emit(FavoriteErorrState(massege: "فشل إرسال التقييم"));
      }
    } catch (e) {
      _revertFavoriteChange(event.id);
      emit(FavoriteErorrState(massege: e.toString()));
    }
  }

  void _revertFavoriteChange(int id) {
    latestSites = latestSites!.map((e) {
      if (e.id == id) {
        if(e.favoriteId ==null){

          return e.copyWith(favoriteId: 1);
        }else{
          return e.copyWith(favoriteId:  null );

        }
      }
      return e;
    }).toList();

  }

  FutureOr<void> _favoriteGroupTrip(FavoriteGroupTripEvent event, Emitter<HomeState> emit) async {
    // تحديث القوائم بطريقة صحيحة
    _revertFavoriteGroupChange(event.id);
    // latestSites = latestSites!.map((e) {
    //   if (e.id == event.id) {
    //     return e.copyWith(favoriteId: e.favoriteId == null ? 1 : null);
    //   }
    //   return e;
    // }).toList();
    //
    // latestWithOffers = latestWithOffers!.map((e) {
    //   if (e.id == event.id) {
    //     return e.copyWith(favoriteId: e.favoriteId == null ? 1 : null);
    //   }
    //   return e;
    // }).toList();
    emit(FavoriteLoadingState());

    try {
      final response = await DioHelper.postData(
        url: ApiConstance.favoriteSite,
        token: HeaderConstant.token,
        data: {
          "type": "group_trip",
          "id": "${event.id}",
        },
      );

      if (response.statusCode == 200) {
        print("ss");

        emit(FavoriteSuccessState());
      } else {
        // إرجاع التغيير إذا فشل الطلب
        _revertFavoriteGroupChange(event.id);
        emit(FavoriteErorrState(massege: "فشل إرسال التقييم"));
      }
    } catch (e) {
      _revertFavoriteGroupChange(event.id);
      emit(FavoriteErorrState(massege: e.toString()));
    }
  }

  void _revertFavoriteGroupChange(int id) {
    groupTrip = groupTrip!.map((e) {
      if (e.id == id) {
        if(e.favoriteId ==null){

          return e.copyWith(favoriteId: 1);
        }else{
          return e.copyWith(favoriteId:  null );

        }
      }
      return e;
    }).toList();

    latestWithOffers = latestWithOffers!.map((e) {
      if (e.id == id) {
        print("id:${e.favoriteId}");
        if(e.favoriteId ==null){
          print("1");
          return e.copyWith(favoriteId: 1);
        }else{
          print("2");
          return e.copyWith(favoriteId:  null );

        }
      }
      return e;
    }).toList();
  }
}
