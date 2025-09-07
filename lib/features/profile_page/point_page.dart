import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/profile_page/controller/profil_controller_bloc.dart';
import 'package:travel_app/features/profile_page/model/point_model.dart';

class PointPage extends StatelessWidget {
  ProfilControllerBloc bloc;
   PointPage({super.key,required this.bloc});
  
  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final theme = Theme.of(context).textTheme;

    return BlocProvider.value(
      value: bloc,
  child: Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBarComponent(),

        body: BlocBuilder<ProfilControllerBloc, ProfilControllerState>(
          buildWhen:
              (context, state) =>
                  state is GetPointLoadingState ||
                  state is GetPointSuccessState ||
                  state is GetPointErorrState,
          builder: (context, state) {
            if (state is GetProfilLoadingState) {
              return const Center(child: CircularProgressIndicator());
            } else if (bloc.point != null) {
              UserPointsModel model = bloc.point!;
              return Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Card(
                      clipBehavior: Clip.hardEdge,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 35,
                              backgroundColor: Theme.of(
                                context,
                              ).cardColor.withOpacity(0.8),
                              child: Icon(
                                Icons.add,
                                color: mainColor,
                                size: 35,
                              ),
                            ),
                            SizedBox(width: 10),
                            Text(
                              "${localizer.translate('point')}:",
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(color: mainColor),
                            ),
                            SizedBox(width: 10),
                            Text(
                              "${model.totalPoints}",
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        itemBuilder: (context, index) {
                          return PointItem(model: model.details[index]);
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(height: 5);
                        },
                        itemCount: model.details.length,
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error, size: 50, color: mainColor),
                    SizedBox(height: screenHeight(context) * 0.05),
                    Text(
                      "No Data",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    ),
);
  }

}

class PointItem extends StatelessWidget {
  PointDetail model;
   PointItem({super.key,required this.model});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${model.actionType}:",
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(color: mainColor),
                ),
                SizedBox(height: 10),
                Text(
                  "${model.date}",
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                ),
              ],
            ),
            SizedBox(width: 10),
            Text("${model.points}", style: Theme.of(context).textTheme.titleSmall),
          ],
        ),
      ),
    );
  }
}
