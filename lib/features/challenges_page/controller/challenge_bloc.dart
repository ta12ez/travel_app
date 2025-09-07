import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/features/challenges_page/model/challenge_model.dart';

part 'challenge_event.dart';
part 'challenge_state.dart';
class ChallengeBloc extends Bloc<ChallengeEvent, ChallengeState> {
  ChallengeBloc() : super(ChallengeInitial()) {
    on<FetchChallengesEvent>(_getChallenges);
    on<ToggleChallengeExpandEvent>(_toggleExpand);
  }

  FutureOr<void> _getChallenges(FetchChallengesEvent event, Emitter<ChallengeState> emit) async {
    emit(ChallengeLoadingState());

    try {
      final response = await DioHelper.getData(url: ApiConstance.getChallenges);

      if (response.statusCode == 200 && response.data["data"] != null) {
        final List<dynamic> data = response.data["data"];

        List<ChallengeModel> challenges = data.map((e) => ChallengeModel.fromJson(e)).toList();
         print("challenges: ${response.data}");
        emit(ChallengeSuccessState(challenges));
      } else {
        emit(ChallengeErrorState("فشل في تحميل التحديات"));
      }
    } catch (e) {
      emit(ChallengeErrorState("حدث خطأ أثناء جلب البيانات: $e"));
    }
  }

  FutureOr<void> _toggleExpand(ToggleChallengeExpandEvent event, Emitter<ChallengeState> emit) {
    if (state is ChallengeSuccessState) {
      final currentState = state as ChallengeSuccessState;
      final updatedChallenges = List<ChallengeModel>.from(currentState.challenges);

      updatedChallenges[event.index] = updatedChallenges[event.index].copyWith(
        isExpanded: !updatedChallenges[event.index].isExpanded,
      );

      emit(ChallengeSuccessState(updatedChallenges));
    }
  }
}