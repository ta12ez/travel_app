import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/text_from_filde_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/suggestion_screen/controller/suggestion_bloc.dart';

class SuggestionScreen extends StatelessWidget {
   SuggestionScreen({super.key});
  TextEditingController _email=TextEditingController();
  TextEditingController _suggestion=TextEditingController();
  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations
        .localeOf(context)
        .languageCode == 'ar';

    return BlocProvider(
      create: (context) => SuggestionBloc(),
      child: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar: AppBarComponent(),
       body: Padding(
         padding: const EdgeInsets.all(10.0),
         child: SingleChildScrollView(child:
         Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Text("${localizer.translate("your_suggestions")}",style: Theme.of(context).textTheme.titleSmall!.copyWith(color: mainColor),),
             SizedBox(height: 30,),
             TextFromFildeComponent(
               hintText: localizer.translate('email'),
               prefixIcon: Icons.email,
               controller: _email,
               keyboardType: TextInputType.emailAddress,
             ),
            SizedBox(height: 10,),
             TextFromFildeComponent(
               hintText: localizer.translate('your_suggestions'),
            //   prefixIcon: Icons.lightbulb_outline,
               controller: _suggestion,
               keyboardType: TextInputType.text,
               maxLines: 5,

             ),
             
             SizedBox(height: 20,),
             BlocBuilder<SuggestionBloc, SuggestionState>(
  builder: (context, state) {
    SuggestionBloc bloc=BlocProvider.of<SuggestionBloc>(context);
    if(state is AddSuggestionLoadingState){
      return Center(
        child: CircularProgressIndicator(color: mainColor,),
      );
    }
    return SizedBox(
               width: double.infinity,
               child: ButtomComponent(text: "${localizer.translate("send")}", onPressed: (){
                 bloc.add(AddSuggestionEvent(email: _email.text, suggestion: _suggestion.text));
               }),
             );
  },
)
           ],
         )),
       ),
        ),
      ),
    );
  }
}
