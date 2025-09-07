import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';

part 'forget_password_event.dart';
part 'forget_password_state.dart';

class ForgetPasswordBloc extends Bloc<ForgetPasswordEvent, ForgetPasswordState> {
  ForgetPasswordBloc() : super(ForgetPasswordInitial()) {
    on<ForgetPasswordEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<SendCodeEvent>(_onSendCode);
    on<ResendCodeEvent>(_onResendCode);
    on<TickEvent>(_onTick);
    on<VerifyCodeEvent>(_onVerifyCode);

    on<ChangePasswordVisibilityEvent>(_changePassWordVisibility);
    on<ChangeRePasswordVisibilityEvent>(_changeRePassWordVisibility);
    on<ReEnterEmailEvent>(_reterunToEnterEmail);
    on<ResetPasswordEvent>(_onResetPassword);
  }
  Timer? _timer;
  static const int _startTime = 60;
 String email="";
void _reterunToEnterEmail (ReEnterEmailEvent event, Emitter<ForgetPasswordState> emit){
  emit(ForgetPasswordInitial());
}
  void _onSendCode(SendCodeEvent event, Emitter<ForgetPasswordState> emit)async {
  emit(CodeSentLoadingState());
  try {
    final response = await DioHelper.postData(
      url: ApiConstance.sendCode,
      data: {
        "email": event.email,
      },
    );

    if (response.statusCode == 200) {
       showToast(msg: "تم ارسال الكود", state: ToastState.SUCCESS);
       email = event.email;
      emit(CodeSentState(timeLeft: _startTime));
      _startTimer(emit);
    } else {
      showToast(msg: "خطأ بالارسال", state: ToastState.ERORR);

      emit(CodeSentErrorState(massege: "خطأ"));
    }
  }catch( e){
    if (e is DioException) {
      if (e.response != null) {
        print("Error: ${e.response?.data}");
        showToast(msg:"الرجاء اعادة المحاولة", state: ToastState.ERORR);
      } else {
        print("Error: ${e.message}");
        showToast(msg: "  تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
      }
    } else {
      print("Unexpected error: $e");
      showToast(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
    }
    emit(CodeSentErrorState(massege: "خطأ"));
  }


  }

  void _onResendCode(ResendCodeEvent event, Emitter<ForgetPasswordState> emit) async{
  emit(ReCodeSentLoadingState());
    try {
      final response = await DioHelper.postData(
        url: ApiConstance.sendCode,
        data: {
          "email": email,
        },
      );

      if (response.statusCode == 200) {
        showToast(msg: "تم ارسال الكود الى ايميلك ", state: ToastState.SUCCESS);

        emit(CodeSentState(timeLeft: _startTime));
        _startTimer(emit);
      } else {
        showToast(msg: "خطأ بالارسال", state: ToastState.ERORR);

        emit(ReCodeSentErrorState(massege: "خطأ"));
      }
    }catch( e){
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
          showToast(msg:"الرجاء اعادة المحاولة", state: ToastState.ERORR);
        } else {
          print("Error: ${e.message}");
          showToast(msg: "  تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
        }
      } else {
        print("Unexpected error: $e");
        showToast(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
      }
      emit(ReCodeSentErrorState(massege: "خطأ"));
    }

  }

  void _onTick(TickEvent event, Emitter<ForgetPasswordState> emit) {
    if (state is CodeSentState) {
      final current = (state as CodeSentState).timeLeft;
      if (current > 0) {
        emit(CodeSentState(timeLeft: current - 1));
      } else {
        emit(CodeExpiredState());
        _timer?.cancel();
      }
    }
  }
  String code="";
  void _onVerifyCode(VerifyCodeEvent event, Emitter<ForgetPasswordState> emit) async{
    emit(CodeLoadingState());
    try {
      final response = await DioHelper.postData(
        url: ApiConstance.verifyCode,
        data: {
          "code": event.code,
        },
      );

      if (response.statusCode == 200) {
        showToast(msg: "تم التاكد من الكود", state: ToastState.SUCCESS);
        code=event.code;
        emit(CodeVerifiedState(code: event.code));

      } else {
        showToast(msg: "خطأ بالتاكد", state: ToastState.ERORR);

        emit(CodeErrorState("Invalid Code"));
      }
    }catch( e){
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
          showToast(msg:"الرجاء اعادة المحاولة", state: ToastState.ERORR);
        } else {
          print("Error: ${e.message}");
          showToast(msg: "  تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
        }
      } else {
        print("Unexpected error: $e");
        showToast(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
      }
      emit(CodeErrorState("Invalid Code"));
    }

  }

  void _startTimer(Emitter<ForgetPasswordState> emit) {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      add(TickEvent());
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
  bool passWordVisibility = false;
  FutureOr<void> _changePassWordVisibility(
      ChangePasswordVisibilityEvent event, Emitter<ForgetPasswordState>emit) {
    passWordVisibility = !passWordVisibility;
    emit(ChangePassWordVisibilityState(passWordVisibility: passWordVisibility));
  }
  bool rePassWordVisibility = false;
  FutureOr<void> _changeRePassWordVisibility(
      ChangeRePasswordVisibilityEvent event, Emitter<ForgetPasswordState>emit) {
    rePassWordVisibility = !rePassWordVisibility;
    emit(ChangeRePassWordVisibilityState(rePassWordVisibility: rePassWordVisibility));
  }

  void _onResetPassword(ResetPasswordEvent event, Emitter<ForgetPasswordState> emit) async{
    emit(ResetPasswordLoadingState());
    try {
      final response = await DioHelper.postData(
        url: ApiConstance.resetPassword,
        data: {
          "code": event.code,
          "password": event.passWord
        }
        ,
      );

      if (response.statusCode == 200) {
        showToast(msg: "تم تغيير كلمة السر", state: ToastState.SUCCESS);

        emit(ResetPasswordSuccessState());

      } else {
        showToast(msg: "خطأ بالتغيير", state: ToastState.ERORR);

        emit(ResetPasswordErrorState(massege: "Invalid Code"));
      }
    }catch( e){
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
          showToast(msg:"الرجاء اعادة المحاولة", state: ToastState.ERORR);
        } else {
          print("Error: ${e.message}");
          showToast(msg: "  تأكد من جودة الاتصال ", state: ToastState.WARNING);
        }
      } else {
        print("Unexpected error: $e");
        showToast(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
      }
      emit(ResetPasswordErrorState(massege: "Invalid Code"));
    }

  }

}

