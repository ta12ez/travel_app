import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, BlocProvider;
import 'package:travel_app/core/component/app_bar_component.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/challenges_page/components/challenge_item.dart';
import 'package:travel_app/features/challenges_page/controller/challenge_bloc.dart';

class ChallengesPage extends StatelessWidget {
  const ChallengesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider(
      create: (_) => ChallengeBloc()..add(FetchChallengesEvent()),
      child: Directionality(
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar: AppBarComponent(),
          body: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: BlocBuilder<ChallengeBloc, ChallengeState>(
                    builder: (context, state) {
                      ChallengeBloc bloc = BlocProvider.of<ChallengeBloc>(context);
                      if (state is ChallengeLoadingState) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is ChallengeErrorState) {
                        return Center(child: Text(state.message));
                      } else if (state is ChallengeSuccessState) {
                        return  RefreshIndicator(
                          onRefresh: () async {
                            print("tt");
                            bloc.add(FetchChallengesEvent());
                          },
                          displacement: 10,
                          color: mainColor,
                          backgroundColor: Theme.of(context).cardColor,
                          child: ListView.separated(
                            itemCount: state.challenges.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 10),
                            itemBuilder: (context, index) => ChallengeItem(
                              challenge: state.challenges[index],
                              index: index,
                            ),
                          ),
                        );
                      } else {
                        return  RefreshIndicator(
                          onRefresh: () async {
                            print("tt");
                            bloc.add(FetchChallengesEvent());
                          },
                          displacement: 10,
                          color: mainColor,
                          backgroundColor: Theme.of(context).cardColor,
                          child: SingleChildScrollView(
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
      ),
    );
  }
}
