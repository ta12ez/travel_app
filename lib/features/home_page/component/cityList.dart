import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:travel_app/core/component/no_data_component.dart';
import 'package:travel_app/core/component/shimmer_component.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/home_page/component/city_card.dart';
import 'package:travel_app/features/home_page/controller/home_bloc.dart';
import 'package:travel_app/features/home_page/model/governorates_model.dart';

class Citylist extends StatelessWidget {
  Citylist({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      buildWhen:
          (previous,current) =>
          current is GetAllGovernorateErorrState ||
              current is GetAllGovernorateSuccessState ||
              current is GetAllGovernorateLoadingState,
      builder: (context, state) {
        HomeBloc bloc = BlocProvider.of<HomeBloc>(context);
        if (state is GetAllGovernorateLoadingState) {
          return ShimmerComponent(
            height: screenHeight(context) * 0.36,
            width: screenWidth(context) * 0.45,
            scrollDirection: Axis.horizontal,
            borderRadius: BorderRadius.all(Radius.circular(16)),
          );
        } else if (bloc.allGovernorates != null &&
            bloc.allGovernorates!.isNotEmpty) {
          return SizedBox(
            height: screenHeight(context) * 0.36,
            child: AnimationLimiter(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: bloc.allGovernorates!.length,
                separatorBuilder: (context, index) => SizedBox(width: 5),
                itemBuilder: (context, index) {
                  return AnimationConfiguration.staggeredList(
                    position: index,
                    duration: const Duration(milliseconds: 500),
                    child: SlideAnimation(
                      horizontalOffset: 50.0,
                      curve: Curves.fastOutSlowIn,
                      child: FadeInAnimation(
                        child: ScaleAnimation(
                          child: CityCard(
                            governorates: bloc.allGovernorates![index],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        } else {
          return NoDataComponent();
        }
      },
    );
  }
}
