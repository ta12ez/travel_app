import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';

part 'payment_event.dart';
part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  PaymentBloc() : super(PaymentInitial()) {
    on<PaymentEvent>((event, emit) {
    });
    on<ValidatePaymentEvent>(_validatePayment);
  }
  FutureOr<void> _validatePayment(
    ValidatePaymentEvent event,
    Emitter<PaymentState> emit,
  ) async {
    emit(ValidatePaymentLoading());
    try {
      final responce = await DioHelper.postData(
        url: ApiConstance.validatePayment,
        token: HeaderConstant.token,
        data: {"session_id": "${event.sessionId}"},
      );
      if (responce.statusCode == 200) {
        showToast(
          msg: "تم الدفع و تسجيل الحجز كمدفوع",
          state: ToastState.SUCCESS,
        );
        emit(ValidatePaymentSuccess(message: "${responce.data["message"]}",sessionId: event.sessionId));
      }
    } catch (e) {
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
          showToast(
            msg: "لم نتمكن من اكمال تثبيت الدفع ",
            state: ToastState.ERORR,
          );
          emit(ValidatePaymentError(message: "${e.response?.data["message"]}",sessionId: event.sessionId));
        } else {
          print("Error: ${e.message}");
          showToast(
            msg: "  تأكد من جودة الاتصال او صحة URL",
            state: ToastState.WARNING,
          );
          emit(ValidatePaymentError(message: "${e.message}",sessionId: event.sessionId));
        }
      } else {
        print("Unexpected error: $e");

        showToast(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
        emit(ValidatePaymentError(message: "${e.toString()}",sessionId: event.sessionId));
      }
    }
  }
}
