import 'package:equatable/equatable.dart';

class ErorrMessageModel extends Equatable{
  final String statusMessage;
const  ErorrMessageModel({
    required this.statusMessage,
});
 factory ErorrMessageModel.fromJson(Map<String,dynamic> json)=>ErorrMessageModel(
     statusMessage: json["message"],
 );

  @override

  List<Object?> get props => [statusMessage];
}