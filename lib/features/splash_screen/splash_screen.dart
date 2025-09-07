import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/core/services/cache_helper.dart';
import 'package:travel_app/features/border_screen/on_bording_screen.dart';
import 'package:travel_app/main_page/main_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
    Widget startScreen;

    if( CacheHelper.getData(key: "token") != null){

      HeaderConstant.token=CacheHelper.getData(key: "token");

      print("tokennn:${HeaderConstant.token}");
      startScreen = MainPage();
    }else{
      startScreen = OnBordingScreen();
    }
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>startScreen),(Route<dynamic> route) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF00BFA6), Color(0xFF009FDB)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
          child: Center(
            child: ScaleTransition(
              scale: _animation,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(isArabic?'assets/images/logo12.png':'assets/images/logo11.png', height: 400),
                     Text(
                      localizer.translate("welcome"),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: whitColor) ,
                    ),
                    SizedBox(height: 20,),
                    Text(localizer.translate("welcome2"),style:  Theme.of(context).textTheme.titleSmall?.copyWith(color: whitColor),)
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
