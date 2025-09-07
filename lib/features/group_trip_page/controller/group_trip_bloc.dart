import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/group_trip_page/model/groupTripModel.dart';

part 'group_trip_event.dart';
part 'group_trip_state.dart';

class GroupTripBloc extends Bloc<GroupTripEvent, GroupTripState> {
  GroupTripBloc() : super(GroupTripInitial()) {
    on<GetGroupTripsEvent>(_getGroupTrips);
    on<FavoriteSiteEvent>(_favoriteSite);
    on<FilterTripsByActivityEvent>(_onFilterAttachment);
    on<FilterTripsByRangePriceEvent>(_onFilterPriceRange);
    on<FilterTripsByRatingEvent>(_onFilterRating);
    on<FilterTripsByOffersEvent>(_onFilterOffers);
    on<AllFilterEvent>(_applyNoFilters);
    on<ApplyFilterEvent>(_applyFilters);

  }
  bool offirFilter=false;
  List<GroupTripModel>? groupTrips;
  List<Attachment>?attachment;
  List<double>?rating;
  double? minRating;
  int? attachmentsFilter;
  double? minPrice;
  double? maxPrice;
  List<GroupTripModel>? allGroupTrips;
FutureOr<void> _getGroupTrips(GetGroupTripsEvent event,Emitter<GroupTripState> emit) async{
    emit(GetGroupTripsLoadingState());

    try {
      final response = await DioHelper.getData(url: ApiConstance.getGroupTrip,token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data != null) {
        allGroupTrips=[];

        final List<dynamic> data = response.data["data"];
        print("groups:$data");
        print("Type of data: ${response.data["data"].runtimeType}");
        allGroupTrips=data.map((e)=>GroupTripModel.fromJson(e)).toList();
        attachment=[];
        rating=[];
        final existingIdsActivity = attachment!.map((e) => e.id).toSet();
        groupTrips=allGroupTrips;
        allGroupTrips?.forEach((e){
          attachment!.addAll(
            e.attachments.where((item) => !existingIdsActivity.contains(item.id)),
          );
          if(!rating!.contains(e.averageRating)){
            rating!.add(e.averageRating??0);
          }
        });
        rating!.sort();
        print(groupTrips!.first.id);
        emit(GetGroupTripsSuccessState());
      } else {
        emit(GetGroupTripsErrorState(masseg: "فشل في تحميل التحديات"));
      }
    } catch (e) {
      print(e.toString());
      emit(GetGroupTripsErrorState(masseg: "حدث خطأ أثناء جلب البيانات: $e"));
    }
}
  FutureOr<void> _favoriteSite(FavoriteSiteEvent event, Emitter<GroupTripState> emit) async {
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
          "type": "group_trip",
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
    groupTrips = groupTrips!.map((e) {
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

  void _onFilterAttachment(FilterTripsByActivityEvent e, Emitter<GroupTripState> emit) {
    attachmentsFilter = (attachmentsFilter == e.attachments) ? null : e.attachments;
    add(ApplyFilterEvent());
  }
  void _onFilterOffers(FilterTripsByOffersEvent e, Emitter<GroupTripState> emit) {
  if(offirFilter==true){
    offirFilter=false;
  }else{
    offirFilter=e.offers;

  }
    add(ApplyFilterEvent());
  }
  void _onFilterPriceRange(FilterTripsByRangePriceEvent e, Emitter<GroupTripState> emit) {
    final same = (minPrice == e.minPrice && maxPrice == e.maxPrice);
    if (same) {
      minPrice = maxPrice = null;
    } else {
      minPrice = e.minPrice;
      maxPrice = e.maxPrice;
    }
    add(ApplyFilterEvent());
  }

  void _onFilterRating(FilterTripsByRatingEvent e, Emitter<GroupTripState> emit) {
    minRating = (minRating == e.minRating) ? null : e.minRating;
    add(ApplyFilterEvent());
  }
  void _applyFilters(ApplyFilterEvent e, Emitter<GroupTripState> emit) {
    groupTrips = [];
    groupTrips= allGroupTrips!.where((site) {
      if (attachmentsFilter != null && !site.attachments.any((a) => a.id == attachmentsFilter)) return false;
      if (minPrice != null && maxPrice != null) {
        if (site.finalPrice < minPrice! || site.finalPrice > maxPrice!) return false;
      }
      if (minRating != null && site.averageRating != minRating!) return false;
      if(offirFilter && site.discountPercentage==null)return false;
     if(offirFilter && site.discountPercentage==0)return false;

      return true;
    }).toList();
    emit(ApplyFilterState(groupTrips: groupTrips??[],minRating: minRating,attachmentsFilter: attachmentsFilter,maxPrice: maxPrice,minPrice: minPrice,offers: offirFilter));
  }
  void _applyNoFilters(AllFilterEvent e, Emitter<GroupTripState> emit) {
    groupTrips = allGroupTrips;
    attachmentsFilter=null;
    offirFilter=false;
    maxPrice=null;
    minPrice=null;
    minRating=null;
    emit(ApplyFilterState(groupTrips: groupTrips??[],minRating: minRating,attachmentsFilter: attachmentsFilter,maxPrice: maxPrice,minPrice: minPrice,offers: offirFilter));
  }

}

