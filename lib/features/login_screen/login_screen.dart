import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/component/text_buttom.dart';
import 'package:travel_app/core/component/text_from_filde_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/core/firebase/controller/notification_bloc.dart';
import 'package:travel_app/core/services/cache_helper.dart';
import 'package:travel_app/features/forget_password_screen/forget_password_screen.dart';
import 'package:travel_app/features/login_screen/controller/login_bloc.dart';
import 'package:travel_app/main_page/main_page.dart';

import '../register_screen/register_screen.dart' show RegisterScreen;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  late AnimationController _cardController;
  late Animation<Offset> _cardOffsetAnimation;
  late Animation<double> _cardOpacityAnimation;

  @override
  void initState() {
    super.initState();

    _cardController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _cardOffsetAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _cardController, curve: Curves.easeOut));

    _cardOpacityAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _cardController, curve: Curves.easeIn));

    _cardController.forward();
  }

  @override
  void dispose() {
    _cardController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider(
      create: (context) => LoginBloc(),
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
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: screenHeight(context)*0.05,),
                  InkWell(
                    onTap: (){
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => MainPage(),
                                ),
                                (Route<dynamic> route) => false,
                              );

                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      clipBehavior: Clip.hardEdge,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        color: Theme.of(context).cardColor,

                      ),
                      child: Text(localizer.translate('skip'),style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: mainColor),),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: SlideTransition(
                          position: _cardOffsetAnimation,
                          child: FadeTransition(
                            opacity: _cardOpacityAnimation,
                            child: Card(
                              elevation: 8,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        localizer.translate('login'),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(color: mainColor),
                                      ),
                                      const SizedBox(height: 24),
                                      TextFromFildeComponent(
                                        hintText: localizer.translate('email'),
                                        prefixIcon: Icons.email,
                                        controller: emailController,
                                      ),
                                      const SizedBox(height: 16),
                                      BlocBuilder<LoginBloc, LoginState>(
                                        builder: (context, state) {
                                          LoginBloc bloc =
                                              BlocProvider.of<LoginBloc>(
                                                context,
                                              );
                                          return TextFromFildeComponent(
                                            prefixIcon: Icons.password,
                                            hintText: localizer.translate(
                                              'password',
                                            ),
                                            controller: passController,
                                            obscureText:
                                                !bloc.passWordVisibility,
                                            suffixIcon:
                                                bloc.passWordVisibility
                                                    ? Icons.visibility_outlined
                                                    : Icons
                                                        .visibility_off_outlined,
                                            suffixAction: () {
                                              bloc.add(
                                                ChangePasswordVisibilityEvent(
                                                  passwordVisibility:
                                                      !bloc.passWordVisibility,
                                                ),
                                              );
                                            },
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 24),

                                      BlocConsumer<LoginBloc, LoginState>(
                                        listener: (context, state) {
                                          NotificationBloc notificationBloc=BlocProvider.of<NotificationBloc>(context);
                                          if (state is LoginSuccessState) {
                                            notificationBloc.add(SendTokenEvent(token: CacheHelper.getData(key: "fcm_token") ));
                                            navigateAndPop(
                                              context: context,
                                              page: MainPage(),
                                            );
                                          }
                                        },
                                        builder: (context, state) {
                                          LoginBloc bloc =
                                              BlocProvider.of<LoginBloc>(
                                                context,
                                              );
                                          if (state is LoginLoadState) {
                                            return Container(
                                              height: 50,
                                              decoration: BoxDecoration(
                                                gradient: const LinearGradient(
                                                  colors: [
                                                    Color(0xFF00C897),
                                                    Color(0xFF007CF0),
                                                  ],
                                                  begin: Alignment.centerLeft,
                                                  end: Alignment.centerRight,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                              ),
                                              width: double.infinity,
                                              child: Center(
                                                child:
                                                    CircularProgressIndicator(
                                                      padding: EdgeInsets.all(
                                                        10,
                                                      ),
                                                    ),
                                              ),
                                            );
                                          }
                                          return Container(
                                            width: double.infinity,
                                            child: ButtomComponent(
                                              text: localizer.translate(
                                                'login',
                                              ),
                                              onPressed: () {
                                                bloc.add(
                                                  LoginToEvent(
                                                    email: emailController.text,
                                                    password:
                                                        passController.text,
                                                  ),
                                                );
                                              },
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Text(
                                            localizer.translate(
                                              'do_not_have_account',
                                            ),
                                            style:
                                                Theme.of(
                                                  context,
                                                ).textTheme.bodySmall,
                                          ),
                                          TextButtonComponent(
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder:
                                                      (context) =>
                                                          RegisterScreen(),
                                                ),
                                              );
                                            },
                                            text: localizer.translate(
                                              'register',
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            "${localizer.translate('forget_your_password')}?",
                                            style:
                                            Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                          ),
                                          TextButtonComponent(
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder:
                                                      (context) =>
                                                          ForgetPasswordScreen(email: emailController.text,),
                                                ),
                                              );
                                            },
                                            text:
                                                localizer.translate("reset"),
                                          ),
                                        ],
                                      ),
                                      // Row(
                                      //   children: [
                                      //     Text(
                                      //       localizer.translate(
                                      //         'do_you_want_to_skip',
                                      //       ),
                                      //       style:
                                      //           Theme.of(
                                      //             context,
                                      //           ).textTheme.bodySmall,
                                      //     ),
                                      //     TextButtonComponent(
                                      //       onPressed: () {
                                      //         Navigator.pushAndRemoveUntil(
                                      //           context,
                                      //           MaterialPageRoute(
                                      //             builder:
                                      //                 (context) => MainPage(),
                                      //           ),
                                      //           (Route<dynamic> route) => false,
                                      //         );
                                      //       },
                                      //       text: localizer.translate('skip'),
                                      //     ),
                                      //   ],
                                      // ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
