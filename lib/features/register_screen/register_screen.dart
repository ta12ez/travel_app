import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/component/text_buttom.dart';
import 'package:travel_app/core/component/text_from_filde_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/firebase/controller/notification_bloc.dart';
import 'package:travel_app/core/services/cache_helper.dart';
import 'package:travel_app/features/login_screen/login_screen.dart';
import 'package:travel_app/features/register_screen/controller/register_bloc.dart';
import 'package:travel_app/main_page/main_page.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenScreenState();
}

class _RegisterScreenScreenState extends State<RegisterScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _FirstNameController = TextEditingController();
  final TextEditingController _LastNameController = TextEditingController();
  final TextEditingController _NationalIdController = TextEditingController();
  final TextEditingController _PhoneController = TextEditingController();
  final TextEditingController _EmailController = TextEditingController();
  final TextEditingController _PassController = TextEditingController();
  final TextEditingController _RePassController = TextEditingController();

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
      create: (context) => RegisterBloc(),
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
                        child: Form(
                          key: _formKey,
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  localizer.translate('create_account'),
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(color: mainColor),
                                ),
                                const SizedBox(height: 24),

                                // BlocBuilder<RegisterBloc, RegisterState>(
                                //   builder: (context, state) {
                                //     final bloc = BlocProvider.of<RegisterBloc>(
                                //       context,
                                //     );
                                //
                                //     return Stack(
                                //       alignment: Alignment.bottomRight,
                                //       children: [
                                //         GestureDetector(
                                //           onTap: () {
                                //             bloc.add(ChangeImageEvent());
                                //           },
                                //           child: CircleAvatar(
                                //             radius: 40,
                                //             backgroundColor: Colors.grey[300],
                                //             backgroundImage:
                                //                 bloc.images != null
                                //                     ? FileImage(
                                //                       File(bloc.images!.path),
                                //                     )
                                //                     : null,
                                //             child:
                                //                 bloc.images == null
                                //                     ? Icon(
                                //                       Icons.person,
                                //                       size: 40,
                                //                       color: Colors.grey[700],
                                //                     )
                                //                     : null,
                                //           ),
                                //         ),
                                //         Container(
                                //           decoration: BoxDecoration(
                                //             color: mainColor,
                                //             shape: BoxShape.circle,
                                //             border: Border.all(
                                //               color: Colors.white,
                                //               width: 2,
                                //             ),
                                //           ),
                                //           padding: const EdgeInsets.all(4),
                                //           child: const Icon(
                                //             Icons.camera_alt,
                                //             size: 16,
                                //             color: Colors.white,
                                //           ),
                                //         ),
                                //       ],
                                //     );
                                //   },
                                // ),
                                const SizedBox(height: 16),
                                TextFromFildeComponent(
                                  hintText: localizer.translate('name'),
                                  prefixIcon: Icons.person,
                                  controller: _FirstNameController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return localizer.translate(
                                        'required_field',
                                      );
                                    }
                                    return null;
                                  },
                                  keyboardType: TextInputType.name,
                                ),
                                const SizedBox(height: 16),
                                TextFromFildeComponent(
                                  hintText: localizer.translate('last_name'),
                                  prefixIcon: Icons.person,
                                  controller: _LastNameController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return localizer.translate(
                                        'required_field',
                                      );
                                    }
                                    return null;
                                  },
                                  keyboardType: TextInputType.name,
                                ),
                                const SizedBox(height: 16),

                                BlocBuilder<RegisterBloc, RegisterState>(
                                  builder: (context, state) {
                                    RegisterBloc bloc =
                                        BlocProvider.of<RegisterBloc>(context);
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Theme.of(context).cardColor,
                                        borderRadius: BorderRadius.circular(50),
                                        border: Border.all(
                                          color: Theme.of(context).cardColor,
                                        ),
                                      ),
                                      child: DropdownButton<String>(
                                        isExpanded: true,
                                        underline: SizedBox(),
                                        value: bloc.selectedCityValue,
                                        hint: Text(
                                          localizer.translate('choose_city'),
                                          style:
                                              Theme.of(
                                                context,
                                              ).textTheme.bodyMedium,
                                        ),
                                        items:
                                            bloc.cities.map((city) {
                                              return DropdownMenuItem<String>(
                                                value: city['value'],
                                                child: Text(
                                                  city['name'],
                                                  style:
                                                      Theme.of(
                                                        context,
                                                      ).textTheme.bodyMedium,
                                                ),
                                              );
                                            }).toList(),
                                        onChanged: (value) {
                                          if (value != null) {
                                            bloc.add(
                                              ChangeCitesEvent(city: value),
                                            );
                                          }
                                        },
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(height: 16),
                                TextFromFildeComponent(
                                  hintText: localizer.translate('phone_number'),
                                  prefixIcon: Icons.phone,
                                  controller: _PhoneController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return localizer.translate(
                                        'required_field',
                                      );
                                    } else if (!RegExp(
                                      r'^\d{10}$', // ✅ فقط 10 أرقام
                                    ).hasMatch(value)) {
                                      return localizer.translate(
                                        'invalid_phone',
                                      );
                                    }
                                    return null;
                                  },

                                  keyboardType: TextInputType.phone,
                                ),
                                const SizedBox(height: 16),
                                TextFromFildeComponent(
                                  hintText: localizer.translate('national_id'),
                                  prefixIcon: Icons.person,
                                  controller: _NationalIdController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return localizer.translate(
                                        'required_field',
                                      );
                                    } else if (value.length < 6) {
                                      return localizer.translate(
                                        'invalid_national_id',
                                      );
                                    }
                                    return null;
                                  },
                                  keyboardType: TextInputType.number,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  localizer.translate('id_front'),
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                                const SizedBox(height: 8),
                                BlocBuilder<RegisterBloc, RegisterState>(
                                  builder: (context, state) {
                                    final bloc = BlocProvider.of<RegisterBloc>(
                                      context,
                                    );
                                    return InkWell(
                                      onTap:
                                          () =>
                                              bloc.add(PickFrontIdImageEvent()),
                                      child: Container(
                                        height: 120,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: Colors.grey,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child:
                                            bloc.frontIdImage != null
                                                ? Image.file(
                                                  File(bloc.frontIdImage!.path),
                                                  fit: BoxFit.cover,
                                                )
                                                : Center(
                                                  child: Icon(
                                                    Icons.upload_file,
                                                    size: 40,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                      ),
                                    );
                                  },
                                ),
                                //
                                // const SizedBox(height: 16),
                                // Text(
                                //   localizer.translate('id_back'),
                                //   style: Theme.of(context).textTheme.titleSmall,
                                // ),
                                // const SizedBox(height: 8),
                                // BlocBuilder<RegisterBloc, RegisterState>(
                                //   builder: (context, state) {
                                //     final bloc = BlocProvider.of<RegisterBloc>(
                                //       context,
                                //     );
                                //     return InkWell(
                                //       onTap:
                                //           () =>
                                //               bloc.add(PickBackIdImageEvent()),
                                //       child: Container(
                                //         height: 120,
                                //         decoration: BoxDecoration(
                                //           border: Border.all(
                                //             color: Colors.grey,
                                //           ),
                                //           borderRadius: BorderRadius.circular(
                                //             12,
                                //           ),
                                //         ),
                                //         child:
                                //             bloc.backIdImage != null
                                //                 ? Image.file(
                                //                   File(bloc.backIdImage!.path),
                                //                   fit: BoxFit.cover,
                                //                 )
                                //                 : Center(
                                //                   child: Icon(
                                //                     Icons.upload_file,
                                //                     size: 40,
                                //                     color: Colors.grey,
                                //                   ),
                                //                 ),
                                //       ),
                                //     );
                                //   },
                                // ),

                                const SizedBox(height: 16),
                                TextFromFildeComponent(
                                  hintText: localizer.translate('email'),
                                  prefixIcon: Icons.email,
                                  controller: _EmailController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return localizer.translate(
                                        'required_field',
                                      );
                                    } else if (!RegExp(
                                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$', // ✅ لاحظ حذف \$ من النهاية
                                    ).hasMatch(value)) {
                                      return localizer.translate(
                                        'invalid_email',
                                      );
                                    }
                                    return null;
                                  },

                                  keyboardType: TextInputType.emailAddress,
                                ),
                                const SizedBox(height: 16),
                                BlocBuilder<RegisterBloc, RegisterState>(
                                  builder: (context, state) {
                                    RegisterBloc bloc =
                                        BlocProvider.of<RegisterBloc>(context);
                                    return Column(
                                      children: [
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
                                      ],
                                    );
                                  },
                                ),

                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        localizer.translate('your_safety'),
                                        style:
                                            Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                      ),
                                    ),
                                    BlocBuilder<RegisterBloc, RegisterState>(
                                      builder: (context, state) {
                                        RegisterBloc bloc =
                                            BlocProvider.of<RegisterBloc>(
                                              context,
                                            );
                                        return Checkbox(
                                          value: bloc.safety,
                                          onChanged: (value) {
                                            bloc.add(
                                              ChangeSafetyEvent(safety: value!),
                                            );
                                          },
                                          activeColor: mainColor,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                BlocConsumer<RegisterBloc, RegisterState>(
                                  listener: (context, state) {
                                    NotificationBloc notificationBloc=BlocProvider.of<NotificationBloc>(context);

                                    if (state is RegisterSuccessState) {
                                      notificationBloc.add(SendTokenEvent(token: CacheHelper.getData(key: "fcm_token") ));
                                      navigateAndPop(
                                        context: context,
                                        page: MainPage(),
                                      );
                                    }
                                  },
                                  builder: (context, state) {
                                    RegisterBloc bloc =
                                        BlocProvider.of<RegisterBloc>(context);
                                    if (state is RegisterLoadingState) {
                                      return Container(
                                        height: 50,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFF00C897),
                                              Color(0xFF007CF0),
                                            ],
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                        ),
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            padding: EdgeInsets.all(10),
                                          ),
                                        ),
                                      );
                                    }
                                    return SizedBox(
                                      width: double.infinity,
                                      child:
                                          bloc.safety
                                              ? ButtomComponent(
                                                text: localizer.translate(
                                                  'register',
                                                ),
                                                onPressed: () {
                                                  if (_formKey.currentState!
                                                      .validate()) {
                                                    bloc.add(
                                                      SubmitRegisterEvent(
                                                        firstName:
                                                            _FirstNameController
                                                                .text,
                                                        lastName:
                                                            _LastNameController
                                                                .text,
                                                        nationalNumber:
                                                            _NationalIdController
                                                                .text,
                                                        phone:
                                                            _PhoneController
                                                                .text,
                                                        email:
                                                            _EmailController
                                                                .text,
                                                        password:
                                                            _PassController
                                                                .text,
                                                      ),
                                                    );
                                                    // Proceed with register
                                                  }
                                                },
                                              )
                                              : Container(
                                                height: 50,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  color:
                                                      Theme.of(
                                                        context,
                                                      ).cardColor,
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    localizer.translate(
                                                      'register',
                                                    ),
                                                    style:
                                                        Theme.of(
                                                          context,
                                                        ).textTheme.bodyMedium,
                                                  ),
                                                ),
                                              ),
                                    );
                                  },
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      localizer.translate('have_account'),
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                    TextButtonComponent(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => LoginScreen(),
                                          ),
                                        );
                                      },
                                      text: localizer.translate('login'),
                                    ),
                                  ],
                                ),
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
          ),
        ),
      ),
    );
  }
}
