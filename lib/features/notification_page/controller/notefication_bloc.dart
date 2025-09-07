import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/notification_page/model/notification_model.dart';

part 'notefication_event.dart';
part 'notefication_state.dart';

class NoteficationBloc extends Bloc<NoteficationEvent, NoteficationState> {
  NoteficationBloc() : super(NoteficationInitial()) {
    on<NoteficationEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<GetNotificationEvent>(_getNotification);
    on<ReadNotificationEvent>(_readNotification);
  }
  List<NotificationModel>? notifications;

  FutureOr<void> _getNotification(GetNotificationEvent event, Emitter<NoteficationState> emit) async {
    emit(GetNotificationLoadingState());
    print(2);

    try {
      final response = await DioHelper.getData(url: ApiConstance.index,token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data!= null) {
        final List<dynamic> data = response.data;
        notifications = data.map((e)=>NotificationModel.fromJson(e)).toList();
        print("challenges: ${response.data}");
        emit(GetNotificationSuccessState(notifications: notifications??[]));
      } else {
        emit(GetNotificationErrorState());
      }
    } catch (e) {
      print(e.toString());

      emit(GetNotificationErrorState());
    }
  }
  FutureOr<void> _readNotification(
      ReadNotificationEvent event,
      Emitter<NoteficationState> emit,
      ) async {
    final previousNotifications = List<NotificationModel>.from(notifications ?? []);
    notifications = notifications
        ?.map((n) => n.copyWith(isRead: 1))
        .toList();

    emit(ReadNotificationLoadingState());


    try {
      final response = await DioHelper.postData(
        url: ApiConstance.markAsRead,
        token: HeaderConstant.token,
        data: {},
      );

      if (response.statusCode == 200) {
        print("Success");
        emit(ReadNotificationSuccessState(notifications: notifications ?? []));

      } else {
        notifications = previousNotifications;
        emit(ReadNotificationErrorState());
      }
    } catch (e) {
      print("Error: $e");

      notifications = previousNotifications;
      emit(ReadNotificationErrorState());
    }
  }

}
