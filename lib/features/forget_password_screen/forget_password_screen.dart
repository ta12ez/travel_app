import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/component/text_buttom.dart';
import 'package:travel_app/core/component/text_from_filde_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/forget_password_screen/controller/forget_password_bloc.dart';
import 'package:travel_app/features/forget_password_screen/re_enter_password_screen.dart';

class ForgetPasswordScreen extends StatelessWidget {
  String email;
  ForgetPasswordScreen({super.key ,required this.email});
  final TextEditingController emailController = TextEditingController();
  final TextEditingController codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    emailController.text=email;
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    var formkey = GlobalKey<FormState>();
    return BlocProvider(
      create: (_) => ForgetPasswordBloc(),

      child: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,

        child: Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF00BFA6), Color(0xFF009FDB)],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: BlocConsumer<ForgetPasswordBloc, ForgetPasswordState>(
                      listener: (context, state) async{
                        ForgetPasswordBloc bloc = BlocProvider.of<ForgetPasswordBloc>(context);

                        if (state is CodeVerifiedState) {
                       Navigator.push(context, MaterialPageRoute(builder: (context)=>ReEnterPasswordScreen(bloc: bloc,code:bloc.code)));

                        }

                          if (state is CodeErrorState) {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title:  Text(localizer.translate("invalid_code")),
                                content:  Text("${localizer.translate("do_you_want_to_re_enter_email")}"),
                                actions: [
                                  TextButtonComponent(
                                    onPressed: () {
                                      Navigator.pop(context);
                                      bloc.add(ReEnterEmailEvent());
                                    },
                                    text:  localizer.translate("re_enter_email"),
                                  ),
                                  TextButtonComponent(
                                    onPressed: () {
                                      Navigator.pop(context); 
                                      
                                    },color: Colors.grey,
                                    text:  localizer.translate("wait"),
                                  ),
                                ],
                              ),
                            );
                          }

                      },
                      builder: (context, state) {
                        final bloc = BlocProvider.of<ForgetPasswordBloc>(context);

                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 600),
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween<Offset>(
                                  begin: const Offset(0.2, 0),
                                  end: Offset.zero,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: SingleChildScrollView(
                            child: Form(
                              key: formkey,
                              child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                                key: ValueKey(state.runtimeType), // مهم ل AnimatedSwitcher
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                   Text(
                                    "${localizer.translate("forget_your_password")}",
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),),


                                  if (state is ForgetPasswordInitial ||state is CodeSentLoadingState||state is CodeSentErrorState||
                                      state is CodeErrorState) ...[
                                    const SizedBox(height: 10),
                                    Text(
                                      "${localizer.translate("enter_your_email_to_reset")}",
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),),
                                    const SizedBox(height: 20),

                                    TextFromFildeComponent(
                                      controller: emailController,
                                      hintText: "${localizer.translate('email')}",
                                      keyboardType: TextInputType.emailAddress,
                                    ),
                                    const SizedBox(height: 16),
                                    Center(
                                      child:state is CodeSentLoadingState?CircularProgressIndicator(color: mainColor,) :ButtomComponent(text: "${localizer.translate("sent_cod")}", onPressed: (){
                                        bloc.add(SendCodeEvent(emailController.text));

                                      }),
                                    ),


                                  ],

                                  if (state is CodeSentState ||state is ReCodeSentErrorState||state is ReCodeSentLoadingState||
                                      state is CodeLoadingState||state is CodeErrorState||state is CodeVerifiedState||
                                      state is CodeExpiredState) ...[
                                    const SizedBox(height: 20),

                                    TextFromFildeComponent(controller: codeController,
                                      hintText: localizer.translate("enter_the_code"),
                                      validator: (value){
                                      if(value!.isNotEmpty){
                                        return null;
                                      }else{
                                        return localizer.translate("enter_the_code");
                                      }
                                      },

                                    ),
                                    const SizedBox(height: 12),
                                    Center(
                                      child:state is CodeLoadingState?CircularProgressIndicator(color: mainColor,) :ButtomComponent(text: localizer.translate("check"), onPressed: (){
                                        if(formkey.currentState!.validate()) {
                                          bloc.add(VerifyCodeEvent(
                                              codeController.text));
                                        }
                                      }),
                                    ),
                                    const SizedBox(height: 12),

                                      Row(
                                        children: [
                                          Text(
                                           localizer.translate("resend_after"),
                                            style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.grey)
                                          ),
                                          SizedBox(width: 5,),
                                           if(state is ReCodeSentLoadingState)
                                             CircularProgressIndicator(color: mainColor,strokeWidth: 0.5,),
                                          if(state is CodeSentState)
                                          Text(
                                              "${state.timeLeft}",
                                              style: Theme.of(context).textTheme.bodySmall!.copyWith(color: mainColor)
                                          ),
                                          if (state is CodeExpiredState)

                                            TextButtonComponent(onPressed: () {
                                              bloc.add(ResendCodeEvent());
                                            }, text: localizer.translate("resend"),

                                          ),
                                        ],
                                      ),

                                  ],
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
