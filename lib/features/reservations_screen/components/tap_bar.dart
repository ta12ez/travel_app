import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';

class ReservationTapBar extends StatelessWidget {
  const ReservationTapBar({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
        ),
        child: TabBar(
          indicator: BoxDecoration(

            color: mainColor,
            borderRadius: BorderRadius.circular(25),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          labelColor: Theme.of(context).textTheme.titleSmall?.color,
          unselectedLabelColor: Theme.of(context).textTheme.titleSmall?.color,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          overlayColor: MaterialStateProperty.all(Colors.transparent),
          dividerColor: Colors.transparent,
          tabs:  [
            Tab(child: Text(localizer.translate('pending'))),
            Tab(child: Text(localizer.translate('approved'))),
            Tab(child: Text(localizer.translate('paid'))),


          ],
        ),
      ),
    );
  }
}
