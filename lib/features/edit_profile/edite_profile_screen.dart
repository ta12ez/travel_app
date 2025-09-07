import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/component/text_buttom.dart';
import 'package:travel_app/core/component/text_from_filde_component.dart'
    show TextFromFildeComponent;
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/edit_profile/component/title_component.dart';
import 'package:travel_app/features/edit_profile/controller/edit_profilr_bloc.dart';
import 'package:travel_app/features/profile_page/controller/profil_controller_bloc.dart';
import 'package:travel_app/features/profile_page/model/profile_model.dart';

class EditeProfileScreen extends StatelessWidget {
  UserProfileModel profileModel;
  ProfilControllerBloc profilControllerBloc;
  final TextEditingController _FirstNameController = TextEditingController();
  final TextEditingController _LastNameController = TextEditingController();
  final TextEditingController _NationalIdController = TextEditingController();
  final TextEditingController _PhoneController = TextEditingController();

  final TextEditingController _EmailController = TextEditingController();

  final TextEditingController _PassController = TextEditingController();
  final TextEditingController _RePassController = TextEditingController();

  EditeProfileScreen({super.key, required this.profileModel,required this.profilControllerBloc});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider(
      create:
          (context) => EditProfilrBloc(selectedCityValue: profileModel.address),
      child: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,

        child: Scaffold(
          appBar:  AppBarComponent(),
          body: Padding(
            padding: const EdgeInsets.all(10.0),
            child: SingleChildScrollView(
              child: BlocConsumer<EditProfilrBloc, EditProfilrState>(
                listener: (context, state) {
                  if(state is EditProfilSuccessState||state is EditProfilImageSuccessState){
                    profilControllerBloc.add(GetProfilEvent());
                    navigatPop(context: context);
                  }
                },
                builder: (context, state) {
                  final bloc = BlocProvider.of<EditProfilrBloc>(context);

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      if(state is EditProfilLoadingState||state is EditProfilImageLoadingState)
                        LinearProgressIndicator(color: mainColor,),
                      // Row(
                      //   children: [
                      //     Stack(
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
                      //                     ? FileImage(File(bloc.images!.path))
                      //                     // : profileModel.personalPhoto != null
                      //                     // ? NetworkImage(
                      //                     //   '${profileModel.personalPhoto}',
                      //                     //
                      //                     // )
                      //                     : null,
                      //             child:
                      //                 bloc.images == null &&
                      //                         profileModel.personalPhoto == null
                      //                     ? Icon(
                      //                       Icons.person,
                      //                       size: 40,
                      //                       color: Colors.grey[700],
                      //                     )
                      //                     : null,
                      //           ),
                      //         ),
                      //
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
                      //     ),
                      //     SizedBox(width: 25),
                      //     Column(
                      //       children: [
                      //         TextButtonComponent(
                      //           onPressed: () {
                      //             if(bloc.images!=null){
                      //               bloc.add(ChangeImageProfileEvent());
                      //             }
                      //           },
                      //           text: 'save',
                      //           color:
                      //               bloc.images != null
                      //                   ? mainColor
                      //                   : Colors.grey,
                      //         ),
                      //         SizedBox(height: 25),
                      //         TextButtonComponent(
                      //           onPressed: () {
                      //             if(profileModel.personalPhoto!=null){
                      //             bloc.add(DeleteImageProfileEvent());
                      //             }
                      //           },
                      //           text: 'delete',
                      //           color: profileModel.personalPhoto!=null?Colors.red:Colors.grey,
                      //         ),
                      //       ],
                      //     ),
                      //   ],
                      // ),
                      SizedBox(height: 16),

                      SizedBox(height: 16),
                      TitleComponent(title: localizer.translate('name')),
                      TextFromFildeComponent(
                        hintText: profileModel.firstName,
                        prefixIcon: Icons.person,
                        controller: _FirstNameController,
                        validator: (value) {},
                        keyboardType: TextInputType.name,
                      ),
                      const SizedBox(height: 16),
                      TitleComponent(title: localizer.translate('last_name')),

                      TextFromFildeComponent(
                        hintText: profileModel.lastName,
                        prefixIcon: Icons.person,
                        controller: _LastNameController,
                        validator: (value) {},
                        keyboardType: TextInputType.name,
                      ),
                      const SizedBox(height: 16),
                      TitleComponent(title: localizer.translate('id')),
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          GestureDetector(
                            onTap: () {
                              bloc.add(ChangeImageEvent());
                            },
                            child: Container(
                              height: screenHeight(context) * 0.2,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                border: Border.all(color: mainColor),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.network(
                                  "${profileModel.personalPhoto}",
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.grey[300],
                                      child: Icon(
                                        Icons.broken_image,
                                        color: mainColor,
                                        size: 50,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: mainColor,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2,
                                      ),
                                    ),
                                    padding: const EdgeInsets.all(4),
                                    child: const Icon(
                                      Icons.camera_alt,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                        ],
                      ),
                      Row(
                        children: [
                          TextButtonComponent(
                            onPressed: () {
                              if(bloc.images!=null){
                                bloc.add(ChangeImageProfileEvent());
                              }
                            },
                            text: 'save',
                            color:
                            bloc.images != null
                                ? mainColor
                                : Colors.grey,
                          ),
                          SizedBox(height: 25),
                          TextButtonComponent(
                            onPressed: () {
                              if(profileModel.personalPhoto!=null){
                                bloc.add(DeleteImageProfileEvent());
                              }
                            },
                            text: 'delete',
                            color: profileModel.personalPhoto!=null?Colors.red:Colors.grey,
                          ),
                        ],
                      ),

                      TitleComponent(
                        title: localizer.translate('phone_number'),
                      ),

                      TextFromFildeComponent(
                        hintText: profileModel.phoneNumber,
                        prefixIcon: Icons.phone,
                        controller: _PhoneController,
                        validator: (value) {},
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 16),
                      TitleComponent(title: localizer.translate('choose_city')),

                      BlocBuilder<EditProfilrBloc, EditProfilrState>(
                        builder: (context, state) {
                          EditProfilrBloc bloc =
                              BlocProvider.of<EditProfilrBloc>(context);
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
                                style: Theme.of(context).textTheme.bodyMedium,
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
                                  bloc.add(ChangeCitesEvent(city: value));
                                }
                              },
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      TitleComponent(title: localizer.translate('email')),

                      TextFromFildeComponent(
                        hintText: profileModel.email,
                        prefixIcon: Icons.email,
                        controller: _EmailController,
                        validator: (value) {},
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 16),
                      TitleComponent(
                        title: localizer.translate('national_id'),
                      ),

                      TextFromFildeComponent(
                        prefixIcon: Icons.person,
                        hintText: profileModel.nationalNumber!,
                        controller: _NationalIdController,
                        keyboardType: TextInputType.number,
                      ),
                      // const SizedBox(height: 16),
                      // TitleComponent(title: localizer.translate('password')),
                      //
                      // TextFromFildeComponent(
                      //   prefixIcon: Icons.password,
                      //   hintText: localizer.translate('password'),
                      //   controller: _RePassController,
                      //   suffixIcon: Icons.remove_red_eye_outlined,
                      //   suffixAction: () {},
                      //   validator: (value) {},
                      //   keyboardType: TextInputType.text,
                      // ),
                      const SizedBox(height: 24),
                     state is EditProfilLoadingState? Center(child: CircularProgressIndicator(color: mainColor,),):Container(
                        width: double.infinity,
                        child: ButtomComponent(
                          text: localizer.translate('edite'),
                          onPressed: () {
                            bloc.add(EditProfileSubmitEvent(address: profileModel.address??"", firstName:_FirstNameController.text, lastName: _LastNameController.text, nationalNumber: _NationalIdController.text, phone: _PhoneController.text, email: _EmailController.text));
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
