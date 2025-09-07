import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/search_textfild.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/search_page/components/search_card.dart';
import 'package:travel_app/features/search_page/components/search_trip_card.dart';
import 'package:travel_app/features/search_page/controller/search_bloc.dart';

class SearchPage extends StatelessWidget {
  final String type;
  SearchPage({super.key,required this.type});
 TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider(
  create: (context) => SearchBloc(),
  child: Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,


      child: Scaffold(
        appBar: AppBarComponent(),
        body: Builder(
          builder: (context) {
            SearchBloc bloc = BlocProvider.of<SearchBloc>(context);

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                children: [
                  SearchTextfild(
                    autofocus: true,
                    enabled: true,
                    onChanged: (String val){
                      if(type == "touristic_site"){
                        bloc.add(GetTripSearchEvent(text: val));
                      }else if(type == "group_trip"){
                        bloc.add(GetGroupSearchTripEvent(text: val));
                      }
                    },
                    onEditingComplete: (){},
                    searchController: searchController,
                  ),
                  // Expanded(child: Column(
                  //   children: [
                  //     SizedBox(height: 20,),
                  //     Icon(Icons.search,color: mainColor,size: 50,),
                  //     Text(localizer.translate('search_for_your_trip'),style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),),
                  //   ],
                  // )),
                  BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                if(state is SearchInitial){
                  return Center(
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search, size: 40, color: mainColor),
                Text(
                  "Write To Search",
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(color: mainColor),
                ),
              ],
            ),
                  );
                }
                else if(state is SearchLoadingState){
                  return Center(child: CircularProgressIndicator(color: mainColor,));
                }
                else if(bloc.searchGroupTrips!=null && bloc.searchGroupTrips!.isNotEmpty && type=="group_trip"){
                return Expanded(
                    child: ListView.separated(
                        physics: BouncingScrollPhysics() ,
                        itemBuilder: (context,index)=>SearchGroupTripCard(groupTripModel: bloc.searchGroupTrips![index]),
                        separatorBuilder: (context,index)=>SizedBox(height: 5,),
                        itemCount: bloc.searchGroupTrips!.length),
                  );}
                else if(bloc.searchTrips!=null && bloc.searchTrips!.isNotEmpty && type=="touristic_site"){
                  return Expanded(
            child: ListView.separated(
                physics: BouncingScrollPhysics() ,
                itemBuilder: (context,index)=>SearchTripCard(site: bloc.searchTrips![index]),
                separatorBuilder: (context,index)=>SizedBox(height: 5,),
                itemCount: bloc.searchTrips!.length),
                  );}
                else{
                  return Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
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
                }
              },
            ),

                ],
              ),
            );
          }
        ),

      ),
    ),
);
  }

}
