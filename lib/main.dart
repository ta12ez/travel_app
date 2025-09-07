import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/firebase/controller/notification_bloc.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/core/style/theme.dart';
import 'package:travel_app/features/discount_page/descount_page.dart';
import 'package:travel_app/features/forget_password_screen/forget_password_screen.dart';
import 'package:travel_app/main_page/controller/main_bloc.dart';
import 'package:travel_app/main_page/main_page.dart';
import 'package:travel_app/features/splash_screen/splash_screen.dart';
import 'core/network/dio_helper.dart';
import 'core/services/cache_helper.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('Handling a background message: ${message.data}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  DioHelper.init();
  await CacheHelper.init();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(MyApp(startScreen: SplashScreen()));
}

class MyApp extends StatelessWidget {
  final Widget startScreen;
  const MyApp({super.key, required this.startScreen});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
            NotificationBloc()..add(InitNotification1()),
            lazy: false,
          ),
          BlocProvider(create: (context) => MainBloc()),
        ],
        child: BlocBuilder<MainBloc, MainState>(
          builder: (context, state) {
            MainBloc mainBloc = BlocProvider.of<MainBloc>(context);
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: lightTheme,
              darkTheme: darkTheme,
              themeMode: mainBloc.appThemeMode,
              locale: mainBloc.locale,
              supportedLocales: const [
                Locale('en'),
                Locale('ar'),
              ],
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              localeResolutionCallback: (_, supportedLocales) => mainBloc.locale,
              home: startScreen,
            );
          },
        ),
      ),
    );
  }
}
