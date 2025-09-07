import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/features/search_page/model/search_group_trip_model.dart';
import 'package:travel_app/features/search_page/model/search_trip_model.dart';

import '../../../core/network/header_constant.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc() : super(SearchInitial()) {
  on<GetGroupSearchTripEvent>(_getSearchGroupTrips);
  on<GetTripSearchEvent>(_getSearchTrips);
  on<FavoriteGroupTripEvent>(_favoriteGroupTrip);
  on<FavoriteSiteEvent>(_favoriteSite);
  }

  List<SearchGroupTripModel>? searchGroupTrips;
  FutureOr<void> _getSearchGroupTrips(
      GetGroupSearchTripEvent event, Emitter<SearchState>emit) async
  {
    emit(SearchLoadingState());

    try {
      final response = await DioHelper.getData(
        url: ApiConstance.searchGroupTrip,
        token: HeaderConstant.token,
        data: {
          "q":"${event.text}"
        },
      );

      if (response.statusCode == 200) {

        final List<dynamic> data = response.data["suggestions"];
        searchGroupTrips = data.map((e)=>SearchGroupTripModel.fromJson(e)).toList();
        emit(SearchSuccessState());
      } else {
        emit(SearchErorrState(error: "فشل الدخول: ${response.statusCode}"));
      }
    }catch( e){
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
         // showToast(msg:"الرجاء التأكد من صحة الايميل و كلمة السر", state: ToastState.ERORR);
        } else {
          print("Error: ${e.message}");
         // showToast(msg: "  تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
        }
      } else {
        print("Unexpected error: $e");
      //  showToast(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
      }
      emit(SearchErorrState(error: e.toString()));
    }
  }
  List<SearchTripModel>? searchTrips;
  FutureOr<void> _getSearchTrips(
      GetTripSearchEvent event, Emitter<SearchState>emit) async
  {
    emit(SearchLoadingState());

    try {
      final response = await DioHelper.getData(
        url: ApiConstance.searchTrip,
        token: HeaderConstant.token,
        data: {
          "q":"${event.text}"
        },
      );

      if (response.statusCode == 200) {

        final List<dynamic> data = response.data["suggestions"];
        searchTrips = data.map((e)=>SearchTripModel.fromJson(e)).toList();
        emit(SearchSuccessState());
      } else {
        emit(SearchErorrState(error: "فشل الدخول: ${response.statusCode}"));
      }
    }catch( e){
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
          // showToast(msg:"الرجاء التأكد من صحة الايميل و كلمة السر", state: ToastState.ERORR);
        } else {
          print("Error: ${e.message}");
          // showToast(msg: "  تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
        }
      } else {
        print("Unexpected error: $e");
        //  showToast(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
      }
      emit(SearchErorrState(error: e.toString()));
    }
  }

  FutureOr<void> _favoriteSite(FavoriteSiteEvent event, Emitter<SearchState> emit) async {
    _revertFavoriteChange(event.id);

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
        _revertFavoriteChange(event.id);
        emit(FavoriteErorrState(massege: "فشل التفضيل"));
      }
    } catch (e) {
      _revertFavoriteChange(event.id);
      emit(FavoriteErorrState(massege: e.toString()));
    }
  }

  void _revertFavoriteChange(int id) {
    searchTrips = searchTrips!.map((e) {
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

  FutureOr<void> _favoriteGroupTrip(FavoriteGroupTripEvent event, Emitter<SearchState> emit) async {
    _revertFavoriteGroupChange(event.id);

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
        _revertFavoriteGroupChange(event.id);
        emit(FavoriteErorrState(massege: "فشل إرسال التقييم"));
      }
    } catch (e) {
      _revertFavoriteGroupChange(event.id);
      emit(FavoriteErorrState(massege: e.toString()));
    }
  }

  void _revertFavoriteGroupChange(int id) {
    searchGroupTrips = searchGroupTrips!.map((e) {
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
}
