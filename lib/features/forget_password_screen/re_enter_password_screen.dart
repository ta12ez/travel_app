import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/component/text_from_filde_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/forget_password_screen/controller/forget_password_bloc.dart';
import 'package:travel_app/features/login_screen/login_screen.dart';

class ReEnterPasswordScreen extends StatelessWidget {
  ForgetPasswordBloc bloc;
  String code;
  final TextEditingController _PassController = TextEditingController();
  final TextEditingController _RePassController = TextEditingController();
  var formkey = GlobalKey<FormState>();

  ReEnterPasswordScreen({super.key, required this.bloc,required this.code});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider.value(
      value: bloc,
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
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Card(
                          elevation: 8,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: BlocConsumer<
                            ForgetPasswordBloc,
                            ForgetPasswordState
                          >(
                            listener: (context, state) {
                              if(state is ResetPasswordSuccessState){
                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                              }
                            },

                            builder: (context, state) {
                              return Padding(
                                padding: const EdgeInsets.all(16),
                                child: SingleChildScrollView(
                                  child: Form(
                                    key: formkey,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          localizer.translate('reset_your_password'),
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(color: mainColor),
                                        ),
                                        const SizedBox(height: 24),

                                        TextFromFildeComponent(
                                          prefixIcon: Icons.password,
                                          hintText: localizer.translate(
                                            'password',
                                          ),
                                          controller: _PassController,
                                          obscureText: !bloc.passWordVisibility,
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
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return localizer.translate(
                                                'required_field',
                                              );
                                            } else if (value.length < 8) {
                                              return localizer.translate(
                                                'password_length_error',
                                              );
                                            }
                                            return null;
                                          },
                                          keyboardType: TextInputType.text,
                                        ),
                                        const SizedBox(height: 16),
                                        TextFromFildeComponent(
                                          prefixIcon: Icons.password,
                                          hintText: localizer.translate(
                                            're_password',
                                          ),
                                          obscureText:
                                              !bloc.rePassWordVisibility,
                                          controller: _RePassController,
                                          suffixIcon:
                                              bloc.rePassWordVisibility
                                                  ? Icons.visibility_outlined
                                                  : Icons
                                                      .visibility_off_outlined,
                                          suffixAction: () {
                                            bloc.add(
                                              ChangeRePasswordVisibilityEvent(
                                                rePasswordVisibility:
                                                    !bloc.rePassWordVisibility,
                                              ),
                                            );
                                          },
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return localizer.translate(
                                                'required_field',
                                              );
                                            } else if (value !=
                                                _PassController.text) {
                                              return localizer.translate(
                                                'passwords_do_not_match',
                                              );
                                            }
                                            return null;
                                          },
                                          keyboardType: TextInputType.text,
                                        ),
                                        SizedBox(height: 20,),
                                        state is ResetPasswordLoadingState
                                            ? Container(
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
                                            )
                                            : Container(
                                              width: double.infinity,
                                              child: ButtomComponent(
                                                text: localizer.translate(
                                                  'reset',
                                                ),
                                                onPressed: () {
                                                  if (formkey.currentState!
                                                      .validate()) {
                                                    bloc.add(
                                                      ResetPasswordEvent(
                                                        code: code,
                                                        passWord:
                                                            _PassController
                                                                .text,
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                            ),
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
