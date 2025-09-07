import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/reservations_screen/model/reservation_model.dart';

part 'reservation_event.dart';
part 'reservation_state.dart';

class ReservationBloc extends Bloc<ReservationEvent, ReservationState> {
  ReservationBloc() : super(ReservationInitial()) {

    on<GetReservationEvent>(_getReservation);
    on<CancelReservationEvent>(_cancelReservation);
    on<GetPaidReservationEvent>(_getPaidReservation);

  }
  List<ReservationModel>?cancelledReservation;
  List<ReservationModel>?approvedReservation;
  List<ReservationModel>?pendingReservation;

  FutureOr<void> _getReservation(GetReservationEvent event, Emitter<ReservationState> emit) async {
    if(HeaderConstant.token==""){

    }else{
    emit(GetReservationLoadingState());
    try {
      final response = await DioHelper.getData(url: ApiConstance.getReservation,token: HeaderConstant.token,);

      if (response.statusCode == 200 && response.data["data"] != null) {
        final List<dynamic> approved = response.data["data"]["approved"];
        final List<dynamic> cancelled = response.data["data"]["cancelled"];
        final List<dynamic> pending = response.data["data"]["pending"];
        cancelledReservation = cancelled.map((e)=>ReservationModel.fromJson(e)).toList();
        approvedReservation = approved.map((e)=>ReservationModel.fromJson(e)).toList();
        pendingReservation = pending.map((e)=>ReservationModel.fromJson(e)).toList();
        print("approved:${approved.first}");
        print("cancelled:${cancelled.first}");
        print("pending:${pending.first}");

        // touristicSite=data.map((e)=>FavoriteTouristicSiteModel.fromJson(e)).toList();

        emit(GetReservationSuccessState(approvedReservation: approvedReservation??[], cancelledReservation: cancelledReservation??[], pendingReservation: pendingReservation??[]));
      } else {
        print("exciption");
        emit(GetReservationErrorState(massege: "فشل في تحميل البيانات"));
      }
    } catch (e) {
      print(e.toString());
      emit(GetReservationErrorState(massege: "حدث خطأ أثناء جلب البيانات: $e"));
    }}
  }
  FutureOr<void>_cancelReservation(CancelReservationEvent event,Emitter<ReservationState> emit)async{
    emit(CancelReservationLoadingState());
    try{
      final response = await DioHelper.postData(url: ApiConstance.cancelReservation(event.id),token: HeaderConstant.token);
      if(response.statusCode==200){
        showToast(msg: "cancel success", state: ToastState.SUCCESS);
        emit(CancelReservationSuccessState());
      }
      else{
        showToast(msg: "cancel Erorr", state: ToastState.ERORR);
        emit(CancelReservationErrorState(massege: "فشل الالغاء"));
      }
    } catch(e){

      showToast(msg: "cancel Erorr", state: ToastState.ERORR);
      emit(CancelReservationErrorState(massege: "${e.toString()}"));
    }
  }

  List<ReservationModel>?paidReservation;

  FutureOr<void> _getPaidReservation(GetPaidReservationEvent event, Emitter<ReservationState> emit) async {
    if(HeaderConstant.token==""){

    }else{
    emit(GetReservationLoadingState());
    try {
      final response = await DioHelper.getData(url: ApiConstance.getPaidReservation,token: HeaderConstant.token,);

      if (response.statusCode == 200 && response.data["data"] != null) {
        List<dynamic>data=response.data["data"];
        paidReservation=data.map((e)=>ReservationModel.fromJson(e)).toList();
        // touristicSite=data.map((e)=>FavoriteTouristicSiteModel.fromJson(e)).toList();

        emit(GetPaidReservationSuccessState(reservation: paidReservation??[],));
      } else {
        print("exciption");
        emit(GetPaidReservationErrorState(massege: "فشل في تحميل البيانات"));
      }
    } catch (e) {
      print(e.toString());
      emit(GetPaidReservationErrorState(massege: "حدث خطأ أثناء جلب البيانات: $e"));
    }
  }}
}
