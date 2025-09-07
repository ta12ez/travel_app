import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/core/services/cache_helper.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  NotificationBloc() : super(NotificationInitial()) {
    on<InitNotification1>(_initNotification);
    on<TokenUpdated>(_onTokenUpdated);
    on<SendTokenEvent>(_sendToken);
  }
FutureOr<void> _sendToken(SendTokenEvent event , Emitter<NotificationState>emit)async{
    if(HeaderConstant.token==""){}
    else{
      try {
        final response = await DioHelper.postData(
          url: ApiConstance.storefcm,
          token: HeaderConstant.token,
          data: {
            "fcm_token":"${event.token}"
          }
          ,
        );
       if(response.statusCode==200){
         print(response.statusCode);
       }

      }catch( e){
        if (e is DioException) {
          if (e.response != null) {
            print("Error: ${e.response?.data}");
          } else {
            print("Error: ${e.message}");
          }
        } else {
          print("Unexpected error: $e");
        }

      }
    }

}
  // 🔹 مكون الإشعارات المحلية
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  Future<void> _initNotification(
      InitNotification1 event, Emitter<NotificationState> emit) async
  {
    print('🔹 بدء تهيئة الإشعارات');

    // 1️⃣ طلب صلاحيات الإشعارات
    await FirebaseMessaging.instance.requestPermission(

    );

    // 2️⃣ تهيئة الإشعارات المحلية
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initializationSettings =
    InitializationSettings(android: initializationSettingsAndroid);
    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    // 3️⃣ الحصول على FCM Token الحالي
    final token = await FirebaseMessaging.instance.getToken();
    if (token != null) {
      print('✅ FCM Token: $token');
      await CacheHelper.saveData(key: 'fcm_token', value: token);
      emit(NotificationStateSuccess(fcmToken: token));
    }

    // 4️⃣ تحديث التوكن عند تغيّره
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
      print('🔄 Token Updated: $newToken');
      await CacheHelper.saveData(key: 'fcm_token', value: newToken);
      add(SendTokenEvent(token: newToken));
      add(TokenUpdated(newToken));
    });

    // 5️⃣ استقبال الرسائل عندما يكون التطبيق مفتوح (Foreground)
    FirebaseMessaging.onMessage.listen((message) async {
      print('📩 [Foreground] إشعار: ${message.notification?.title}');
      print('بيانات: ${message.data}');

      // عرض إشعار محلي
      const AndroidNotificationDetails androidDetails =
      AndroidNotificationDetails(
        'trip_channel', // ID القناة
        'Trip Notifications', // اسم القناة
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
      );

      const NotificationDetails notificationDetails =
      NotificationDetails(android: androidDetails);

      await flutterLocalNotificationsPlugin.show(
        0,
        message.notification?.title ?? 'إشعار جديد',
        message.notification?.body ?? '',
        notificationDetails,
        payload: message.data['trip_id'], // استخدمه للتنقل للصفحة لاحقًا
      );
    });

    // 6️⃣ استقبال الإشعارات عند ضغط المستخدم عليها والتطبيق بالخلفية
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print('📩 [Background Click] فتح التطبيق من إشعار');
      print('العنوان: ${message.notification?.title}');
      print('البيانات: ${message.data}');
      // هنا ممكن تستخدم Navigator للوصول لصفحة الرحلة
    });

    // 7️⃣ استقبال الإشعارات عند فتح التطبيق وهو مغلق (Terminated)
    RemoteMessage? initialMessage =
    await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      print('📩 [Terminated] فتح التطبيق من إشعار مغلق');
      print('العنوان: ${initialMessage.notification?.title}');
      print('البيانات: ${initialMessage.data}');
    }
  }

  void _onTokenUpdated(TokenUpdated event, Emitter<NotificationState> emit) {
    emit(NotificationStateSuccess(fcmToken: event.token));
    print('🔄 تم تحديث FCM Token: ${event.token}');
  }
}
