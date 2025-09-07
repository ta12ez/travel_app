import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/trip_detiles/controller/trip_detils_bloc.dart';
import 'package:travel_app/features/trip_detiles/component/place_list_component.dart';

class HotelComponent extends StatelessWidget {
  const HotelComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocBuilder<TripDetilsBloc,TripDetilsState>(
  builder: (context, state) {
    TripDetilsBloc bloc=BlocProvider.of<TripDetilsBloc>(context);
    return InkWell(
      onTap: (){bloc.add(ChangeHotileVisabiltyEvent(isVisability: bloc.hotileVisabilty));},
      child: Card(

        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text('فنادق قريبة',style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),),
                  Spacer(),
                  Icon(Icons.arrow_drop_down_outlined)
                ],
              ),
              if(bloc.hotileVisabilty)
              Divider(),
              if(bloc.hotileVisabilty)
                PlaceListComponent(places: bloc.site?.hotels??[],),
            ],
          ),
        ),
      ),
    );
  },
);
  }
}
