import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/core/services/cache_helper.dart';
import 'package:travel_app/main_page/main_page.dart';

import '../../../core/component/navigator.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<ChangePasswordVisibilityEvent>(_changePassWordVisibility);
    on<LoginToEvent>(_login);
  }
  bool passWordVisibility = false;
  FutureOr<void> _changePassWordVisibility(
      ChangePasswordVisibilityEvent event, Emitter<LoginState>emit) {
    passWordVisibility = !passWordVisibility;
    emit(ChangePassWordVisibilityState(passWordVisibility: passWordVisibility));
  }
  FutureOr<void> _login(
      LoginToEvent event, Emitter<LoginState>emit) async{
    emit(LoginLoadState());
    print("test");
    print(event.email);
    print(event.password);
    try {
      final response = await DioHelper.postData(
        url: ApiConstance.login,
        data: {
          "email": event.email,
          "password": event.password,
        },
      );

      if (response.statusCode == 200) {
         String token = response.data['data']["token"];
         bool saved = await CacheHelper.saveData(key: "token", value: token);

        if (saved) {
          HeaderConstant.token = token;
          emit(LoginSuccessState());
        } else {
          emit(LoginErorrState(Erorr: "فشل حفظ التوكن"));
        }
      } else {
        emit(LoginErorrState(Erorr: "فشل الدخول: ${response.statusCode}"));
      }
    }catch( e){
      if (e is DioException) {
        if (e.response != null) {
          if(e.response?.statusCode==500&&e.response?.data!=null){
           print(e.response?.data);
            showToast(msg:"نعتذر منك لقد تم حظرك", state: ToastState.ERORR);

          }else {
            print("Error: ${e.response?.data}");
            showToast(msg: "الرجاء التأكد من صحة الايميل و كلمة السر",
                state: ToastState.ERORR);
          } } else {
          print("Error: ${e.message}");
            showToast(msg: "  تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
        }
      } else {
        print("Unexpected error: $e");
        showToast(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
      }
      emit(LoginErorrState(Erorr: e.toString()));
    }
  }

}
