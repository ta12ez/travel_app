import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/discount_page/model/discount_code_model.dart';
import 'package:travel_app/features/discount_page/model/discount_point_model.dart';
import 'package:travel_app/features/discount_page/model/payment_reservation.dart';

part 'descount_event.dart';
part 'descount_state.dart';

class DescountBloc extends Bloc<DescountEvent, DescountState> {
  DescountBloc() : super(DescountInitial()) {
    on<GetReservationEvent>(_getReservation);
    on<ApplyDiscountCodeEvent>(_applyDicountCode);
    on<ApplyDiscountPointEvent>(_applyDicountPoint);
    on<CreatePaySessionEvent>(_createPayment);
    on<ChangeDiscuntModeEvent>(_changeMode);
    on<GetUserPointEvent>(_getPoint);


  }
  bool isDisscountApply=false;
  PaymentReservationModel? paymentReservationModel;
  FutureOr<void> _getReservation (GetReservationEvent event,Emitter<DescountState>emit)async{
   emit(GetReservationLoadingState());
   try{
     final response = await DioHelper.getData(url: ApiConstance.getReservationId(event.id),token: HeaderConstant.token);
     if(response.statusCode==200&&response.data["data"]!=null){
       dynamic data =response.data["data"];
       paymentReservationModel = PaymentReservationModel.fromJson(data);
       emit(GetReservationSuccessState(paymentReservationModel: paymentReservationModel!));
     }else{
       emit(GetReservationErrorState(error: "حدث خطا"));
     }
   } catch (e){
     print("q");
     print(e.toString());
     emit(GetReservationErrorState(error: "حدث خطا"));
   }
       
  }
  DiscountCodeModel? discountCodeModel;
  FutureOr<void> _applyDicountCode (ApplyDiscountCodeEvent event,Emitter<DescountState>emit)async{
    emit(ApplyDiscountCodeLoadingState());
    print(HeaderConstant.token);
    print(event.id);
    try{
      final response = await DioHelper.postData(url: ApiConstance.applyDiscountCode,token: HeaderConstant.token,data: {
        "reservation_id": event.id
      });
      if(response.statusCode==200&&response.data!=null){
        dynamic data =response.data;
        discountCodeModel = DiscountCodeModel.fromJson(data);
        isDisscountApply=true;
        emit(ApplyDiscountCodeSuccessState(discountCodeModel: discountCodeModel!));
      }else{
        showToast(msg: "لا يمكنك تطبيق الخصم الان", state: ToastState.ERORR);
        emit(ApplyDiscountCodeErrorState(error: "حدث خطا"));
      }
    } catch (e){
      if(e is DioException){
        if(e.response?.statusCode==500){
         showToast(msg: "لا يمكنك تطبيق الخصم الان لانك استعملت الخصم على هذه الرحلة سابقا",
             state: ToastState.ERORR);}
        else if(e.response?.statusCode==302){
          showToast(msg: "لا يمكنك تطبيق الخصم الان لانك لم تستوفي الشروط",
              state: ToastState.ERORR);
        }else{
          showToast(msg: "لا يمكنك تطبيق الخصم الان ",
              state: ToastState.ERORR);
        }
         print(e.toString());
         emit(ApplyDiscountCodeErrorState(error: "حدث خطا"));
       } else {
        showToast(msg: "لا يمكنك تطبيق الخصم الان", state: ToastState.ERORR);
        print(e.toString());
        emit(ApplyDiscountCodeErrorState(error: "حدث خطا"));
      }}

  }
  DiscountPointModel? discountPointModel;
  FutureOr<void> _applyDicountPoint (ApplyDiscountPointEvent event,Emitter<DescountState>emit)async{
    print(event.id);
    print(event.price);
    print(event.point);
    emit(ApplyDiscountPointLoadingState());
    try{
      print(HeaderConstant.token);
      final response = await DioHelper.postData(url: ApiConstance.applyDiscount,token: HeaderConstant.token,data: {

        "reservation_id": "${event.id}",
        "points_to_use": "${event.point}"
      });

      if(response.statusCode==200&&response.data!=null){
        print(response.data);
        dynamic data =response.data["data"];
        print(data);
       discountPointModel = DiscountPointModel.fromJson(data);
        isDisscountApply=true;

        emit(ApplyDiscountPointSuccessState(discountPointModel: discountPointModel!));
      }else{
        showToast(msg: "لا يمكنك تطبيق الخصم الان", state: ToastState.ERORR);
        emit(ApplyDiscountPointErrorState(error: "حدث خطا"));
      }
    } catch (e){
    if(e is DioException){
      if(e.response!=null&&e.response!.statusCode==500){
    showToast(msg: "لقد استعملت هذا الخصم من قبل",
    state: ToastState.ERORR);
    print(e.toString());
    emit(ApplyDiscountPointErrorState(error: "حدث خطا"));}else{
        showToast(msg: "لا يمكنك تطبيق الخصم الان", state: ToastState.ERORR);
        print(e.toString());
        emit(ApplyDiscountPointErrorState(error: "حدث خطا"));
      }
    } else {
    showToast(msg: "لا يمكنك تطبيق الخصم الان", state: ToastState.ERORR);
    print(e.toString());
    emit(ApplyDiscountPointErrorState(error: "حدث خطا"));
    }}


  }
  String? url;
  FutureOr<void> _createPayment (CreatePaySessionEvent event,Emitter<DescountState>emit)async{
    emit(CreatePaySessionLoadingState());
    try{
      final response = await DioHelper.getData(url: ApiConstance.createPayment(event.id),token: HeaderConstant.token,);
      if(response.statusCode==200&&response.data!=null){
        url = response.data["url"];
        emit(CreatePaySessionSuccessState(url: url!));
      }else{
        emit(CreatePaySessionErrorState(error: "حدث خطا"));
      }
    } catch (e){
      print(e.toString());
      emit(CreatePaySessionErrorState(error: "حدث خطا"));
    }

  }
  String mode = "point";
  FutureOr<void> _changeMode (ChangeDiscuntModeEvent event,Emitter<DescountState>emit)async{
    mode = event.discuntMode;
    emit(ChangeDiscuntModeState(mode: event.discuntMode));

  }
  int? userPoint;
  FutureOr<void> _getPoint (GetUserPointEvent event,Emitter<DescountState>emit)async{
    emit(GetPointLoadingState());
    try{
      final response = await DioHelper.getData(url: ApiConstance.getPoint,token: HeaderConstant.token);
      if(response.statusCode==200&&response.data["data"]!=null){
        userPoint = response.data["data"]["total_points"];

        emit(GetPointSuccessState(point: userPoint!));
      }else{
        emit(GetPointErrorState(error: "حدث خطا"));
      }
    } catch (e){
      print("q2");

      print(e.toString());
      emit(GetReservationErrorState(error: "حدث خطا"));
    }

  }

}
