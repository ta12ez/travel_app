import 'dart:async';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:travel_app/core/component/showToast.dart';
import 'package:travel_app/core/network/api_constance.dart';
import 'package:travel_app/core/network/dio_helper.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/core/services/cache_helper.dart';

part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  RegisterBloc() : super(RegisterInitial()) {
    on<ChangeSafetyEvent>(_changeSafety);
    on<ChangePasswordVisibilityEvent>(_changePassWordVisibility);
    on<ChangeRePasswordVisibilityEvent>(_changeRePassWordVisibility);
   // on<ChangeImageEvent>(_pickImage);
    on<PickFrontIdImageEvent>(_pickFrontId);
    on<PickBackIdImageEvent>(_pickBackId);

    on<ChangeCitesEvent>(_changeCites);
    on<SubmitRegisterEvent>(_submitRegister);
  }

  bool safety = false;

  FutureOr<void> _changeSafety(
      ChangeSafetyEvent event, Emitter<RegisterState>emit) {
    safety = !safety;
    emit(ChangeSafetyState(safety: safety));
  }
  bool passWordVisibility = false;
  FutureOr<void> _changePassWordVisibility(
      ChangePasswordVisibilityEvent event, Emitter<RegisterState>emit) {
    passWordVisibility = !passWordVisibility;
    emit(ChangePassWordVisibilityState(passWordVisibility: passWordVisibility));
  }
  bool rePassWordVisibility = false;
  FutureOr<void> _changeRePassWordVisibility(
      ChangeRePasswordVisibilityEvent event, Emitter<RegisterState>emit) {
    rePassWordVisibility = !rePassWordVisibility;
    emit(ChangeRePassWordVisibilityState(rePassWordVisibility: rePassWordVisibility));
  }
  // XFile? images;
  //
  // final ImagePicker picker = ImagePicker();
  // Future<void> _pickImage(
  //     ChangeImageEvent event, Emitter<RegisterState>emit) async {
  //
  //   final XFile? image = await picker.pickImage(source: ImageSource.gallery);
  //   if (image != null) {
  //
  //       images = image;
  //       emit(AddImagesUpdated(image: images!));
  //
  //   }
  // }
  XFile? frontIdImage;
  XFile? backIdImage;
  final ImagePicker picker = ImagePicker();
  Future<void> _pickFrontId(PickFrontIdImageEvent event, Emitter<RegisterState> emit) async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      frontIdImage = image;
      emit(AddImagesUpdated(image: image));
    }
  }

  Future<void> _pickBackId(PickBackIdImageEvent event, Emitter<RegisterState> emit) async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      backIdImage = image;
      emit(AddImagesUpdated(image: image));
    }
  }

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
  FutureOr<void> _changeCites(
      ChangeCitesEvent event, Emitter<RegisterState>emit) {
    selectedCityValue = event.city;
    emit(ChangeCityState(city: selectedCityValue!));
  }
  FutureOr<void> _submitRegister(
      SubmitRegisterEvent event, Emitter<RegisterState> emit) async
  {
    emit(RegisterLoadingState());
    print("📤 Sending register data...");
    print("Name: ${event.firstName} ${event.lastName}");
    print("Email: ${event.email}");


      // List<MultipartFile> imageFiles = [];
      //
      // if (images != null) {
      //   imageFiles.add(await MultipartFile.fromFile(
      //     images!.path,
      //     filename: images!.path.split('/').last,
      //   ));
      // }
    List<MultipartFile> imageFiles = [];

    if (frontIdImage != null) {
      imageFiles.add(await MultipartFile.fromFile(
        frontIdImage!.path,
        filename: frontIdImage!.path.split('/').last,
      ));
    }
    if (backIdImage != null) {
      imageFiles.add(await MultipartFile.fromFile(
        backIdImage!.path,
        filename: backIdImage!.path.split('/').last,
      ));
    }
    final data = FormData.fromMap({
      'personalPhoto': imageFiles,
      'FirstName': event.firstName,
      'LastName': event.lastName,
      'Nationalnumber': event.nationalNumber,
      'Number': event.phone,
      'Email': event.email,
      'password': event.password,
      'Address': selectedCityValue,
      'responsibility': safety ? 1 : 0,
    });


    print("test");
    print(event.email);
    print(event.password);
    try {
      final response = await DioHelper.postData(
        url: ApiConstance.register,
        data:data,
      );

      if (response.statusCode == 201) {
        String? token = response.data['user']["token"];
        bool saved = await CacheHelper.saveData(key: "token", value: token);

        if (saved) {
          HeaderConstant.token = token!;
          emit(RegisterSuccessState());
        } else {
          emit(RegisterFailureState(message: "فشل حفظ التوكن"));
          print("فشل حفظ التوكن");

        }
      } else {
        emit(RegisterFailureState(message: "فشل الدخول: ${response.statusCode}"));
        print("فشل الدخول: ${response.statusCode}");

      }
    }catch( e){
      if (e is DioException) {
        if (e.response != null) {
          print("Error: ${e.response?.data}");
          showToast(msg:" ${e.response?.data['message']}", state: ToastState.ERORR);
        } else {
          print("Error: ${e.toString()}");
          showToast(msg: "  تأكد من جودة الاتصال او صحة URL", state: ToastState.WARNING);
        }
      } else {
        print("Unexpected error: $e");
        showToast(msg: "حدث خطأ غير متوقع", state: ToastState.ERORR);
      }
      emit(RegisterFailureState(message: e.toString()));
    }
  }



}
