import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';

part 'suggestion_event.dart';
part 'suggestion_state.dart';

class SuggestionBloc extends Bloc<SuggestionEvent, SuggestionState> {
  SuggestionBloc() : super(SuggestionInitial()) {
    on<SuggestionEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<AddSuggestionEvent>(_addSuggestion);
  }
  FutureOr<void> _addSuggestion(AddSuggestionEvent event,Emitter<SuggestionState>emit)async{
    emit(AddSuggestionLoadingState());
    print(HeaderConstant.token);
    try {
      final response = await DioHelper.postData(url: ApiConstance.addSuggestion,token: HeaderConstant.token,data: {
          "email":"${event.email}",
          "Suggestion":"${event.suggestion}"
      });

      if (response.statusCode == 200 ) {
        showToast(msg: "تم تقديم الاقتراح شكرا على مساهمتك بتقدمنا", state: ToastState.SUCCESS);
        emit(AddSuggestionSuccessState());
      } else {
        showToast(msg: "فشل في تقديم الاقتراح ", state: ToastState.ERORR);
        emit(AddSuggestionErrorState());
      }
    } catch (e) {
      print(e.toString());
      showToast(msg: "فشل في تقديم الاقتراح ", state: ToastState.ERORR);

      //  showToast(msg: "حدث خطأ أثناء جلب البيانات: ${e}", state: ToastState.ERORR);
      emit(AddSuggestionErrorState());
    }
  }
  }

