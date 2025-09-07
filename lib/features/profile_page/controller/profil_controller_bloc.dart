import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/profile_page/model/point_model.dart';
import 'package:travel_app/features/profile_page/model/profile_model.dart';

part 'profil_controller_event.dart';
part 'profil_controller_state.dart';

class ProfilControllerBloc extends Bloc<ProfilControllerEvent, ProfilControllerState> {
  ProfilControllerBloc() : super(ProfilControllerInitial()) {
      on<GetProfilEvent>(_getProfile);
      on<GetPointEvent>(_getPoint);
      on<LogoutEvent>(_logout);
  }
  UserProfileModel? profile;
  FutureOr<void> _getProfile(GetProfilEvent event, Emitter<ProfilControllerState> emit) async {
    if(HeaderConstant.token==""){

    }else{
    emit(GetProfilLoadingState());
   print(HeaderConstant.token);
    try {
      final response = await DioHelper.getData(url: ApiConstance.getProfile,token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data["user"] != null) {
        final Map<String,dynamic> data = response.data["user"];
          profile = UserProfileModel.fromJson(data);
        print("challenges: ${response.data}");
        emit(GetProfilSuccessState(model:profile!));
      } else {
        showToast(msg: "فشل في تحميل التحديات", state: ToastState.ERORR);
        emit(GetProfilErorrState("فشل في تحميل التحديات"));
      }
    } catch (e) {
      print(e.toString());
    //  showToast(msg: "حدث خطأ أثناء جلب البيانات: ${e}", state: ToastState.ERORR);
      emit(GetProfilErorrState("حدث خطأ أثناء جلب البيانات: ${e}"));
    }
    }
  }
UserPointsModel? point;
  FutureOr<void> _getPoint(GetPointEvent event, Emitter<ProfilControllerState> emit) async {
    if(HeaderConstant.token==""){

    }else{
    emit(GetPointLoadingState());
    print(HeaderConstant.token);
    try {
      final response = await DioHelper.getData(url: ApiConstance.getPoint,token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data["data"] != null) {
        final Map<String,dynamic> data = response.data["data"];
        point = UserPointsModel.fromJson(data);
        print("challenges: ${response.data}");
        emit(GetPointSuccessState(model:point!));
      } else {
        showToast(msg: "فشل في تحميل التحديات", state: ToastState.ERORR);
        emit(GetPointErorrState("فشل في تحميل التحديات"));
      }
    } catch (e) {
      print(e.toString());
       showToast(msg: "حدث خطأ أثناء جلب البيانات: ${e}", state: ToastState.ERORR);
      emit(GetPointErorrState("حدث خطأ أثناء جلب البيانات: ${e}"));
    }
  }}
  FutureOr<void> _logout(LogoutEvent event, Emitter<ProfilControllerState> emit) async {
    emit(LogoutLoadingState());
    print(HeaderConstant.token);
    try {
      final response = await DioHelper.getData(url: ApiConstance.logout,token: HeaderConstant.token);

      if (response.statusCode == 200 ) {

        emit(LogoutSuccessState());
      } else {
        showToast(msg: "فشل تسجيل الخروج", state: ToastState.ERORR);
        emit(LogoutErorrState("فشل في  تسجيل الخروج"));
      }
    } catch (e) {
      print(e.toString());
      showToast(msg: "حدث خطأ أثناء تسجيل الخروج ", state: ToastState.ERORR);
      emit(GetPointErorrState("حدث خطأ أثناء تسجيل الخروج: ${e}"));
    }
  }

}
