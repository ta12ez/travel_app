import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/text_buttom.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/login_screen/login_screen.dart';
import 'package:travel_app/core/services/cache_helper.dart';

class BordingModels{
  final String imags;
  final String title;
  BordingModels({required this.title,required this.imags});
}
class OnBordingScreen extends StatelessWidget {


  bool islast =false;
  var BoardController=PageController();
  void submit(context){
    // CacheHelper.SaveData(key: 'onBording', value: true).then((value) {
    //   if(value)
    //     {
         Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreen()));
        // }
    // });
  }
  @override
  Widget build(BuildContext context) {

    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    List<BordingModels> bordingIteme=[
      BordingModels( title: localizer.translate("welcomeText"), imags: 'assets/images/logo11.png'),

      BordingModels( title: localizer.translate("onBording1"), imags: 'assets/images/logo13.png'),
      BordingModels( title: localizer.translate("onBording2"), imags: 'assets/images/logo12.png'),
    ];

    return Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child:   Scaffold(
        backgroundColor: whitColor,
      appBar: AppBar(
        backgroundColor: whitColor,
leading:           TextButtonComponent(onPressed: () {  submit(context);}, text: localizer.translate('skip'),),
      ),
      body:Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                onPageChanged: (index){
                 // print(CacheHelper.getData(key: "fcm_token"));
                  if(index == bordingIteme.length -1){
                    islast =true;
                  }else{
                    islast = false;
                  }
                },
                physics: BouncingScrollPhysics(),
                controller: BoardController,
                itemBuilder: (context,index)=>BuildBordingIteme(bordingIteme[index],context),
              itemCount:bordingIteme.length,),
            ),
            SizedBox(height: 40,),
            Row(
              children: [
               SmoothPageIndicator(controller:BoardController , count: bordingIteme.length,effect: ExpandingDotsEffect(
                 dotColor: Colors.grey,
                 activeDotColor: mainColor,
                 dotHeight: 12,
                 dotWidth: 12,
                 spacing: 5,
                 expansionFactor: 4
               ),),
                Spacer(),
                ButtomComponent(
    onPressed: (){
    if(islast){submit(context);}
    else{BoardController.nextPage(duration: Duration(milliseconds: 750), curve:Curves.fastLinearToSlowEaseIn);}}


    , text: localizer.translate('next'),),
              ],
            )
          ],
        ),
      )
      ,
    ));
  }
  Widget BuildBordingIteme(BordingModels item,BuildContext context){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Image(image: AssetImage(item.imags),)),
        Text('${item.title}',style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),),

        SizedBox(height: 30,),
      ],
    );
  }
}
