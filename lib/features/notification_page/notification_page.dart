import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/shimmer_component.dart';
import 'package:travel_app/core/component/text_buttom.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/core/firebase/controller/notification_bloc.dart';
import 'package:travel_app/features/notification_page/components/notification_card.dart';
import 'package:travel_app/features/notification_page/controller/notefication_bloc.dart';
import 'package:travel_app/main_page/controller/main_bloc.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,

      child: BlocProvider(
  create: (context) => NoteficationBloc()..add(GetNotificationEvent()),
  child: Builder(
    builder: (context) {
      NoteficationBloc bloc= BlocProvider.of(context);
      return PopScope(
        canPop: true,
        onPopInvokedWithResult: (didPop, result) {
          MainBloc mainBloc = BlocProvider.of<MainBloc>(context);
          if (didPop) {
          mainBloc.add(GetUnReadNotificationEvent());
          }
        },
        child: Scaffold(
              appBar:  AppBarComponent(
                actions: [
                  TextButtonComponent(onPressed: (){
                    bloc.add(ReadNotificationEvent());
                  }, text: localizer.translate("mark_as_read"))
                ],
              ),
              body: BlocBuilder<NoteficationBloc, NoteficationState>(
          builder: (context, state) {
            if(state is GetNotificationLoadingState){
        return ShimmerComponent(height: screenHeight(context)*0.2, width: double.infinity);
            }
            else if(bloc.notifications!=null&&bloc.notifications!.isNotEmpty){
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.separated(
                  itemBuilder: (context,index){
                    return NotificationCard(title: bloc.notifications![index].title!, disc: bloc.notifications![index].body!,isRead: bloc.notifications![index].isRead!,);
                  }, separatorBuilder: (context,index){
                return SizedBox(height: 10,);
              }, itemCount:bloc.notifications!.length ),
            ),
          ],
        );
            }
            else{
        return SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Column(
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
              ),
            ],
          ),
        );
            }

          },
        ),
            ),
      );
    }
  ),
),
    );
  }

}
