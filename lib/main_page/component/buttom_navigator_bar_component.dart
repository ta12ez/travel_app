import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/main_page/controller/main_bloc.dart';

class CustomBottomNav extends StatelessWidget {
  CustomBottomNav({super.key});


  final List<IconData> icons = [
    Icons.home,
    Icons.favorite_border_outlined,
    Icons.group_add_outlined,
    Icons.event_available,
  ];



  @override
  Widget build(BuildContext context) {

    MainBloc bloc= BlocProvider.of<MainBloc>(context);
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final List<String> labels = [
      localizer.translate('home'),
      localizer.translate('favorite'),
      localizer.translate('group_trip'),
      localizer.translate('reservation'),


    ];
    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration:  BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
            color: Theme.of(context).navigationBarTheme.backgroundColor,
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                color: Colors.black12,
                offset: Offset(0, -1),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(icons.length, (index) {
              final isSelected = index == bloc.index;

              return GestureDetector(
                onTap: () {
                  bloc.add(ChangeNaveBarEvent(page: index));
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: isSelected
                      ? BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00C897), Color(0xFF007CF0)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(30),
                  )
                      : null,
                  child: Row(
                    children: [
                      Icon(
                        icons[index],
                        color: isSelected ? Colors.white : mainColor,
                      ),
                      const SizedBox(width: 8),
                      if (isSelected)
                        Text(
                          labels[index],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Cairo',
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
