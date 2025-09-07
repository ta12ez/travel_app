import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';

part 'edit_profilr_event.dart';
part 'edit_profilr_state.dart';

class EditProfilrBloc extends Bloc<EditProfilrEvent, EditProfilrState> {
  EditProfilrBloc({String? selectedCityValue})
      : selectedCityValue = selectedCityValue?.isNotEmpty == true
      ? selectedCityValue
      : null,
        super(EditProfilrInitial()) {
    on<ChangeImageEvent>(_pickImage);
    on<ChangeCitesEvent>(_changeCites);
    on<EditProfileSubmitEvent>(_editProfile);
    on<ChangeImageProfileEvent>(_editImageProfile);
    on<DeleteImageProfileEvent>(_deleteImageProfile);
  }

  XFile? images;
  final ImagePicker picker = ImagePicker();

  final List<Map<String, dynamic>> cities = [
    {'name': 'دمشق', 'value': 'دمشق'},
    {'name': 'ريف دمشق', 'value': 'ريف دمشق'},
    {'name': 'حلب', 'value': 'حلب'},
    {'name': 'حمص', 'value': 'حمص'},
    {'name': 'اللاذقية', 'value': 'اللاذقية'},
    {'name': 'طرطوس', 'value': 'طرطوس'},
    {'name': 'درعا', 'value': 'درعا'},
    {'name': 'حماة', 'value': 'حماة'},
    {'name': 'إدلب', 'value': 'إدلب'},
    {'name': 'القنيطرة', 'value': 'القنيطرة'},
    {'name': 'الرقة', 'value': 'الرقة'},
    {'name': 'دير الزور', 'value': 'دير الزور'},
    {'name': 'الحسكة', 'value': 'الحسكة'},
    {'name': 'السويداء', 'value': 'السويداء'},
  ];

  String? selectedCityValue;

  Future<void> _pickImage(
      ChangeImageEvent event, Emitter<EditProfilrState> emit) async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      images = image;
      emit(AddImagesUpdated(image: images!));
    }
  }

  FutureOr<void> _changeCites(
      ChangeCitesEvent event, Emitter<EditProfilrState> emit) {
    if (event.city.isNotEmpty) {
      selectedCityValue = event.city;
      emit(ChangeCityState(city: selectedCityValue!));
    }
  }

  FutureOr<void> _editProfile(
      EditProfileSubmitEvent event, Emitter<EditProfilrState> emit) async {
    emit(EditProfilLoadingState());

    try {
      var response = await DioHelper.postData(
        url: ApiConstance.updateProfile,
        data: {
          if (event.firstName.isNotEmpty == true) 'FirstName': event.firstName,
          if (event.lastName.isNotEmpty == true) 'LastName': event.lastName,
          if (event.nationalNumber.isNotEmpty == true)'Nationalnumber': event.nationalNumber,
          if (event.email.isNotEmpty == true) 'Email': event.email,
          if (event.phone.isNotEmpty == true) 'Number': event.phone,
          if (selectedCityValue != null &&
              event.address != selectedCityValue)
            'Address': selectedCityValue!,
        },
        token: HeaderConstant.token,
      );

      if (response.statusCode == 200) {
        showToast(
            msg: "${response.data["message"]}", state: ToastState.SUCCESS);
        emit(EditProfilSuccessState());
      } else {
        emit(EditProfilFailureState(
            message: "فشل التحديث: ${response.statusCode}"));
        showToast(msg: " فشل التحديث ", state: ToastState.ERORR);
      }
    } catch (e) {
      _handleError(e, emit);
    }
  }

  FutureOr<void> _editImageProfile(ChangeImageProfileEvent event,
      Emitter<EditProfilrState> emit) async {
    emit(EditProfilImageLoadingState());

    try {
      List<MultipartFile> imageFiles = [];

      if (images != null) {
        imageFiles.add(await MultipartFile.fromFile(
          images!.path,
          filename: images!.path.split('/').last,
        ));
      } else {
        emit(EditProfilImageFailureState(message: "لم يتم اختيار صورة"));
        return;
      }

      final data = FormData.fromMap({'photo': imageFiles});

      var response = await DioHelper.putData(
        url: ApiConstance.replaceProfilePhoto,
        token: HeaderConstant.token,
        data: data,
      );

      if (response.statusCode == 200) {
        showToast(
            msg: "${response.data["message"]}", state: ToastState.SUCCESS);
        emit(EditProfilImageSuccessState());
      } else {
        emit(EditProfilImageFailureState(
            message: "فشل التحديث: ${response.statusCode}"));
        showToast(msg: " فشل التحديث ", state: ToastState.ERORR);
      }
    } catch (e) {
      _handleError(e, emit, isImage: true);
    }
  }

  FutureOr<void> _deleteImageProfile(DeleteImageProfileEvent event,
      Emitter<EditProfilrState> emit) async {
    emit(EditProfilImageLoadingState());

    try {
      var response = await DioHelper.deleteData(
        url: ApiConstance.deleteProfilePhoto,
        token: HeaderConstant.token,
      );

      if (response.statusCode == 200) {
        showToast(
            msg: "${response.data["message"]}", state: ToastState.SUCCESS);
        emit(EditProfilImageSuccessState());
      } else {
        emit(EditProfilImageFailureState(
            message: "فشل التحديث: ${response.statusCode}"));
        showToast(msg: " فشل التحديث ", state: ToastState.ERORR);
      }
    } catch (e) {
      _handleError(e, emit, isImage: true);
    }
  }

  void _handleError(Object e, Emitter<EditProfilrState> emit,
      {bool isImage = false}) {
    if (e is DioException) {
      if (e.response != null) {
        print("Error:${e.response?.statusCode} ${e.response?.data}");
        showToast(msg: "الرجاء المحاولة لاحقا", state: ToastState.ERORR);
      } else {
        print("Error2: ${e.message}");
        showToast(
            msg: "تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
      }
    } else {
      print("Unexpected error: $e");
      showToast(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
    }
    emit(isImage
        ? EditProfilImageFailureState(message: e.toString())
        : EditProfilFailureState(message: e.toString()));
  }
}
