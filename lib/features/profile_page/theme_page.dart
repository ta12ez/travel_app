import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/main_page/controller/main_bloc.dart';

class ThemePage extends StatelessWidget {
  const ThemePage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';
    MainBloc mainBloc = BlocProvider.of<MainBloc>(context);
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar:  AppBarComponent(),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${localizer.translate('choose_mode')}:",style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),),
                SizedBox(height: screenHeight(context)*0.05,),

                buildLanguageItem(icon: Icons.light_mode_outlined,onTap: () {mainBloc.add(ChangeThemeEvent(themeMode: ThemeMode.light));  }, context: context, con: mainBloc.appThemeMode==ThemeMode.light, title: localizer.translate('light_mode')),
                buildLanguageItem(icon: Icons.dark_mode_outlined,onTap: () {mainBloc.add(ChangeThemeEvent(themeMode: ThemeMode.dark)); }, context: context, con: mainBloc.appThemeMode==ThemeMode.dark, title: localizer.translate('dark_mode')),

              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget buildLanguageItem({required IconData icon,required void Function()? onTap,required BuildContext context,required bool con,required String title})=>  Padding(
    padding: const EdgeInsets.only(top: 5),
    child: InkWell(
      onTap:onTap,
      child: Card(
        clipBehavior: Clip.hardEdge,
        child: Padding(
          padding:  EdgeInsets.symmetric(vertical:  screenHeight(context)*0.02,horizontal: screenWidth(context)*0.02),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Theme.of(context).cardColor.withOpacity(0.8),
                radius: 25,
                child: Icon(icon,color: mainColor,size: 25,),
              ),
              SizedBox(width: 5,),
              Text(title,style: Theme.of(context).textTheme.bodyMedium,),
              Spacer(),
              if(con)
                CircleAvatar(
                  radius: 20,
                  child: Icon(Icons.check,color: mainColor,size: 20,),
                ),
            ],
          ),
        ),
      ),
    ),
  );

}
