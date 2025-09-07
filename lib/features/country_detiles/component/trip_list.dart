import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/country_detiles/component/trip_item.dart';
import 'package:travel_app/features/country_detiles/controller/contry_detiales_bloc.dart';
import 'package:travel_app/features/country_detiles/controller/show_more_trip_bloc.dart';

class TripList extends StatelessWidget {
  const TripList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContryDetialesBloc, ContryDetialesState>(
      builder: (context, state) {
        ContryDetialesBloc bloc =BlocProvider.of<ContryDetialesBloc>(context);
        if(bloc.sites != null ||bloc.sites!.isNotEmpty){
          return ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: bloc.sites!.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) => TripItem(site: bloc.sites![i]),
          );
        }
        return Center(child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 40, color: mainColor),
          Text(
            "No data",
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: mainColor),
          ),
        ],
        ),

        );

      },
    );
  }
}
