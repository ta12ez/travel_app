import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/group_trip_details_screen/model/group_trip_detailes.dart';

import '../../../core/component/showToast.dart';

part 'group_trip_detailes_event.dart';
part 'group_trip_detailes_state.dart';

class GroupTripDetailesBloc extends Bloc<GroupTripDetailesEvent, GroupTripDetailesState> {
  GroupTripDetailesBloc() : super(GroupTripDetailesInitial()) {
    on<GetGroupTripEvent>(_getGroupTrip);
    on<FavoriteSiteEvent>(_favoriteSite);
    on<SendRatingEvent>(_onSendRating);
    on<IncreaseAttachmentEvent>(_increaseAttachment);
    on<DecreaseAttachmentEvent>(_decreaseAttachment);
    on<ChangePeopleNumberEvent>(_changeNumberOfPeople);
    on<AddReservationEvent>(_addReservation);
    on<CalculatePriceEvent>(_calculateFinalPriceCall);
  }
  void _calculateFinalPriceCall(CalculatePriceEvent event,Emitter<GroupTripDetailesState>emit){
    _calculateFinalPrice();
  }
  GroupTripDetailesModel? groupTripDetailesModel;
  FutureOr<void> _getGroupTrip(GetGroupTripEvent event,Emitter<GroupTripDetailesState> emit) async{
    emit(GetGroupTripsLoadingState());

    try {
      final response = await DioHelper.getData(url: ApiConstance.getGroupTripDetailes(event.id),token: HeaderConstant.token);

      if (response.statusCode == 200 && response.data != null) {
        dynamic data = response.data["data"];
        print("groups:$data");
        print("Type of data: ${response.data["data"].runtimeType}");
       groupTripDetailesModel = GroupTripDetailesModel.fromJson(data);

        emit(GetGroupTripsSuccessState());
      } else {
        emit(GetGroupTripsErrorState(masseg: "فشل في تحميل البيانات"));
      }
    } catch (e) {
      print(e.toString());
      emit(GetGroupTripsErrorState(masseg: "حدث خطأ أثناء جلب البيانات: $e"));
    }
  }
  FutureOr<void> _favoriteSite(FavoriteSiteEvent event, Emitter<GroupTripDetailesState> emit) async {
    _revertFavoriteChange(event.id);

    emit(FavoriteLoadingState());

    try {
      final response = await DioHelper.postData(
        url: ApiConstance.favoriteSite,
        token: HeaderConstant.token,
        data: {
          "type": "group_trip",
          "id": "${event.id}",
        },
      );

      if (response.statusCode == 200) {
        print("ss");

        emit(FavoriteSuccessState());
      } else {
        _revertFavoriteChange(event.id);
        emit(FavoriteErorrState(massege: "فشل إرسال التقييم"));
      }
    } catch (e) {
      _revertFavoriteChange(event.id);
      emit(FavoriteErorrState(massege: e.toString()));
    }
  }

  void _revertFavoriteChange(int id) {
    if(groupTripDetailesModel?.favoriteId==null) {
      groupTripDetailesModel = groupTripDetailesModel!.copyWith(favoriteId: 1);
    }else{
      groupTripDetailesModel = groupTripDetailesModel!.copyWith(favoriteId: null);

    }
  }
  FutureOr<void> _onSendRating(SendRatingEvent event, Emitter<GroupTripDetailesState> emit) async {
    emit(SendRatingLoadingState());
    print("rat");
    print(event.rating);
    print(event.siteId);
    try {
      print(HeaderConstant.token);
      final response = await DioHelper.postData(
        url: ApiConstance.rateGroupTrip,
        token: HeaderConstant.token,
        data: {

            "group_trip_id": "${event.siteId}",
            "rate": "${event.rating}"

        },
      );

      if (response.statusCode == 200) {
        print("ss");
        showToast(msg: "تم ارسال التقييم بنجاح", state: ToastState.SUCCESS);
        emit(SendRatingSuccessState());
      } else {
        print("s");
        showToast(msg: "فشل إرسال التقييم", state: ToastState.ERORR);

        emit(SendRatingErrorState(error: "فشل إرسال التقييم"));
      }
    } catch (e) {
      print(e.toString());
      showToast(msg: "فشل إرسال التقييم", state: ToastState.ERORR);


      emit(SendRatingErrorState(error: e.toString()));
    }
  }
  /// قائمة المرفقات المختارة بكامل معلوماتها
  List<Attachment> selectedAttachments = [];
  void _increaseAttachment(IncreaseAttachmentEvent event, Emitter<GroupTripDetailesState> emit) {
    int newCount =0;
    final updatedAttachments = groupTripDetailesModel?.attachments.map((attachment) {

      if (attachment.id == event.id) {
        newCount= attachment.selectedCount + 1;

        // تحديث قائمة المرفقات المختارة
        _updateSelectedAttachments(
          attachment.copyWith(selectedCount: newCount),
        );

        return attachment.copyWith(selectedCount: newCount);
      }
      return attachment;
    }).toList();

    groupTripDetailesModel = groupTripDetailesModel?.copyWith(attachments: updatedAttachments ?? []);
    _calculateFinalPrice();
    emit(ChangeChooseAttachmentState(id: event.id, count: newCount));
  }

  void _decreaseAttachment(DecreaseAttachmentEvent event, Emitter<GroupTripDetailesState> emit) {
    int newCount =0;
    final updatedAttachments = groupTripDetailesModel?.attachments.map((attachment) {
      if (attachment.id == event.id && attachment.selectedCount > 0) {
         newCount = attachment.selectedCount - 1;

        // تحديث قائمة المرفقات المختارة
        _updateSelectedAttachments(
          attachment.copyWith(selectedCount: newCount),
        );

        return attachment.copyWith(selectedCount: newCount);
      }
      return attachment;
    }).toList();

    groupTripDetailesModel = groupTripDetailesModel?.copyWith(attachments: updatedAttachments ?? []);
    _calculateFinalPrice();
    emit(ChangeChooseAttachmentState(id: event.id, count: newCount));
  }

  /// تحديث قائمة المرفقات المختارة
  void _updateSelectedAttachments(Attachment updatedAttachment) {
    final existingIndex = selectedAttachments.indexWhere((a) => a.id == updatedAttachment.id);

    if (updatedAttachment.selectedCount > 0) {
      if (existingIndex >= 0) {
        selectedAttachments[existingIndex] = updatedAttachment;
      } else {
        selectedAttachments.add(updatedAttachment);
      }
    } else {
      if (existingIndex >= 0) {
        selectedAttachments.removeAt(existingIndex);
      }
    }

    // print("المرفقات المختارة:");
    // for (var att in selectedAttachments) {
    //   print(" - ${att.name} x${att.selectedCount} بسعر ${att.price}");
    // }
  }

  int numberOfPeople = 1;
  FutureOr<void> _changeNumberOfPeople (ChangePeopleNumberEvent event,Emitter<GroupTripDetailesState>emit){

    numberOfPeople = event.numberOfPeople;
    _calculateFinalPrice();
    emit(ChangeNumberOfPeopleState(numberOfPeople:numberOfPeople ) );
  }
  double finalPrice=0;
  double tripBasePrice=0;
  double attachmentsTotal=0;
  void _calculateFinalPrice() {
     tripBasePrice = (groupTripDetailesModel?.finalPrice ?? 0) * numberOfPeople;
     attachmentsTotal=0;
     // selectedAttachments.forEach((e){
     //    cost = e.price??0 *e.selectedCount;
     //   attachmentsTotal=attachmentsTotal+(e.price??0*e.selectedCount);
     // });
     attachmentsTotal = selectedAttachments.fold(0, (sum, att) {
       return sum + ((att.price ?? 0) * att.selectedCount);
     });
    //  attachmentsTotal  = selectedAttachments.fold(0, (sum, att) {
    //    print("d${att.selectedCount}");
    //    print("d${att.price}");
    //
    //    print(sum);
    //   return sum + (att.price??0 * att.selectedCount);
    // });

    finalPrice = tripBasePrice + attachmentsTotal;

    print("سعر الرحلة الأساسي: $tripBasePrice");
    print("سعر المرفقات: $attachmentsTotal");
    print("السعر النهائي: $finalPrice");
  }
  List<Map<String,dynamic>> getListAttachmentForApi(){

    List<Map<String,dynamic>>attachment=[];
    for (Attachment e in selectedAttachments) {
      attachment.add({
        "id": "${e.id}",
        "quantity": "${e.selectedCount}"
      });
    }
    print(attachment.toString());
    return attachment;
  }
  FutureOr<void> _addReservation(AddReservationEvent event,Emitter<GroupTripDetailesState>emit) async {
  emit(AddReservationLoadingState());
  print(HeaderConstant.token);
  dynamic data={
    "group_trip_id": event.id,
    "number_of_people": event.numberOfPeople,
    "total_cost": event.totalCost,
    "attachments": event.attachment
  };
  print(data.toString());
  try {
    final response = await DioHelper.postData(url:ApiConstance.addReservation,token: HeaderConstant.token,data:{
      "group_trip_id": "${event.id}",
      "number_of_people": "${event.numberOfPeople}",
      "total_cost": "${event.totalCost}",
      "attachments": event.attachment
    });
    if(response.statusCode==201){
      showToast(msg: "تم ارسال طلب حجز", state: ToastState.SUCCESS);
      emit(AddReservationSuccessState());
    }else{
      showToast(msg: "خطأ بالحجز", state: ToastState.ERORR);
      emit(AddReservationErrorState(error: "خطأ في الحجز"));
    }
  } catch (e) {
    if(e is DioException){
      if(e.response!.statusCode==302){
        print(e.toString());

        showToast(msg: "لقد حجزت سابقا بهذه الرحلة", state: ToastState.ERORR);

      }else{
        print(e.toString());

        showToast(msg: "خطأ بالحجز", state: ToastState.ERORR);

      }
    }else {
      print(e.toString());
      showToast(msg: "خطأ بالحجز", state: ToastState.ERORR);
    }
    emit(AddReservationErrorState(error: "خطأ في الحجز"));
  }
  }

}
