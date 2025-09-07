import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/country_detiles/model/contry_ditailes_model.dart';

part 'contry_detiales_event.dart';
part 'contry_detiales_state.dart';

class ContryDetialesBloc extends Bloc<ContryDetialesEvent, ContryDetialesState> {
  ContryDetialesBloc() : super(ContryDetialesInitial()) {
    on<GetCountryDitailesEvent>(_getGovernoratesDetailes);

    on<FilterTripsByActivityEvent>(_onFilterActivity);
    on<FilterTripsByRangePriceEvent>(_onFilterPriceRange);
    on<FilterTripsByRatingEvent>(_onFilterRating);
    on<FilterTripsByOffersEvent>(_onFilterOffers);
    on<FavoriteSiteEvent>(_favoriteSite);

    on<AllFilterEvent>(_applyNoFilters);
    on<ApplyFilterEvent>(_applyFilters);

  }
  GovernorateModel? governorateModel;
  List<SiteModel>? allSites;
  bool offirFilter=false;
  List<SiteModel>? sites;
  List<ActivityModel>?activitis;
  List<double>?rating;
  double? minRating;
  int? activityFilter;
  double? minPrice;
  double? maxPrice;
  FutureOr<void> _getGovernoratesDetailes(GetCountryDitailesEvent event, Emitter<ContryDetialesState> emit) async {
    emit(GetContryDetialesLoadingState());

    try {
      final response = await DioHelper.getData(url: ApiConstance.getGovernorateDetailes(event.id),token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> siteData = response.data["data"]["original"]["sites"];
        allSites=[];
        if(siteData.isEmpty){
          allSites=[];
        }else {
          allSites = siteData.map((e) => SiteModel.fromJson(e)).toList();
        }print("govs:$siteData");

        final dynamic data = response.data["data"]["original"];
        print("gov:$data");
        governorateModel=GovernorateModel.fromJson(data["governorate"]);
        activitis=[];
        rating=[];
        final existingIdsActivity = activitis!.map((e) => e.id).toSet();
        sites=allSites;
       allSites?.forEach((e){
          activitis!.addAll(
            e.activities!.where((item) => !existingIdsActivity.contains(item.id)),
          );
          if(!rating!.contains(e.averageRating)){
            rating!.add(e.averageRating??0);
          }
        });
        emit(GetContryDetialesSuccessState());
      } else {
        emit(GetContryDetialesErrorState(massege: "فشل في تحميل التحديات"));
      }
    } catch (e) {
      print(e.toString());
      emit(GetContryDetialesErrorState(massege: "حدث خطأ أثناء جلب البيانات: $e"));
    }
  }

  void _onFilterActivity(FilterTripsByActivityEvent e, Emitter<ContryDetialesState> emit) {
    activityFilter = (activityFilter == e.activity) ? null : e.activity;
    add(ApplyFilterEvent());
  }
  void _onFilterOffers(FilterTripsByOffersEvent e, Emitter<ContryDetialesState> emit) {
    offirFilter=e.offers;
    add(ApplyFilterEvent());
  }
  void _onFilterPriceRange(FilterTripsByRangePriceEvent e, Emitter<ContryDetialesState> emit) {
    final same = (minPrice == e.minPrice && maxPrice == e.maxPrice);
    if (same) {
      minPrice = maxPrice = null;
    } else {
      minPrice = e.minPrice;
      maxPrice = e.maxPrice;
    }
    add(ApplyFilterEvent());
  }

  void _onFilterRating(FilterTripsByRatingEvent e, Emitter<ContryDetialesState> emit) {
    minRating = (minRating == e.minRating) ? null : e.minRating;
    add(ApplyFilterEvent());
  }
  void _applyFilters(ApplyFilterEvent e, Emitter<ContryDetialesState> emit) {
    sites = [];
    sites= allSites!.where((site) {
      if (activityFilter != null && !site.activities!.any((a) => a.id == activityFilter)) return false;
      if (minPrice != null && maxPrice != null) {
      //  if (site.finalPrice! < minPrice! || site.finalPrice! > maxPrice!) return false;
      }
      if (minRating != null && site.averageRating != minRating!) return false;
      if(offirFilter && site.discountPercentage==null)return false;
      if(offirFilter && site.discountPercentage==0)return false;

      return true;
    }).toList();
    emit(ApplyFilterState());
  }
  void _applyNoFilters(AllFilterEvent e, Emitter<ContryDetialesState> emit) {
    sites = allSites;
    activityFilter=null;
    offirFilter=false;
    maxPrice=null;
    minPrice=null;
    minRating=null;
    emit(ApplyFilterState());
  }
  FutureOr<void> _favoriteSite(FavoriteSiteEvent event, Emitter<ContryDetialesState> emit) async {
    // تحديث القوائم بطريقة صحيحة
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

    allSites = allSites!.map((e) {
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

    sites = sites!.map((e) {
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

