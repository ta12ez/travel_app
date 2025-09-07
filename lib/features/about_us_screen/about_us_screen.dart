import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/about_us_screen/controller/about_us_cubit.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,

      child: BlocProvider(
        create: (_) => AboutUsCubit(),
        child: Scaffold(
          appBar:AppBarComponent(),
          body: BlocBuilder<AboutUsCubit, void>(
            builder: (context, state) {
              final cubit = context.read<AboutUsCubit>();
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Image.asset("assets/images/about_us.png",
                        height: 200),

                    const SizedBox(height: 16),

                     Text(
                      localizer.translate(
                        'company_name',
                      ),style: theme.titleMedium?.copyWith(color: mainColor),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                     Text(
                     localizer.translate("description"),
                      textAlign: TextAlign.center,
                       style: theme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                     Text(
                      localizer.translate("location"),style: theme.bodyMedium,
                    ),
                    const SizedBox(height: 8),


                    ElevatedButton.icon(
                      onPressed: () => cubit.openPhone("0997432431"),
                      icon: const Icon(Icons.phone,color: whitColor,),
                      label:  Text(localizer.translate("phone"),style: theme.bodyMedium!.copyWith(color: whitColor)),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[700]),
                    ),

                    const SizedBox(height: 8),

                    ElevatedButton.icon(
                      onPressed: () =>
                          cubit.openEmail("naturefriend2023@gmail.com"),
                      icon: const Icon(Icons.email,color: whitColor,),
                      label:  Text(localizer.translate("our_email"),style: theme.bodyMedium!.copyWith(color: whitColor)),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueGrey[700]),
                    ),

                    const SizedBox(height: 8),

                    ElevatedButton.icon(
                      onPressed: () => cubit.openUrl(
                          "https://www.facebook.com/share/1CVyzdAbaZ/"),
                      icon: const Icon(Icons.facebook,color: whitColor,),
                      label:  Text(localizer.translate("facebook"),style: theme.bodyMedium!.copyWith(color: whitColor),),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[800]),
                    ),

                    const SizedBox(height: 16),
                     Text(
                      localizer.translate("creation_date"),
                      style: theme.bodyMedium!.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
