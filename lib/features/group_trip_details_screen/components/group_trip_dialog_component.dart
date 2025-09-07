import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/component/buttom_component.dart';
import 'package:travel_app/core/component/navigator.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/network/header_constant.dart';
import 'package:travel_app/features/group_trip_details_screen/controller/group_trip_detailes_bloc.dart';
import 'package:travel_app/features/login_screen/login_screen.dart';

class GroupTripDialogComponent extends StatelessWidget {
  final GroupTripDetailesBloc bloc;

 const GroupTripDialogComponent({super.key, required this.bloc});

  @override
  Widget build(BuildContext context) {

    return BlocProvider<GroupTripDetailesBloc>.value(
      value: bloc,
      child: BlocConsumer<GroupTripDetailesBloc, GroupTripDetailesState>(
        listener: (context, state) {
          if(state is AddReservationSuccessState){
            navigatPop(context: context);
          }
        },
        builder: (context, state) {
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title:  Text("إكمال الحجز",style: Theme.of(context).textTheme.bodyMedium),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text("كم عدد الأشخاص؟",style: Theme.of(context).textTheme.bodyMedium,),
                const SizedBox(height: 10),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.remove_circle_outline,
                        color: bloc.numberOfPeople > 1 ? mainColor : Colors.grey,
                        size: 30,
                      ),
                      onPressed: bloc.numberOfPeople > 1
                          ? () {
                        bloc.add(ChangePeopleNumberEvent(
                            numberOfPeople: bloc.numberOfPeople - 1));
                      }
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Text("${bloc.numberOfPeople}", style:Theme.of(context).textTheme.titleSmall),
                    const SizedBox(width: 10),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline, color: mainColor, size: 30),
                      onPressed: () {
                        bloc.add(ChangePeopleNumberEvent(
                            numberOfPeople: bloc.numberOfPeople + 1));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // سعر الأشخاص
                Text(
                  "سعر الأشخاص: ${bloc.tripBasePrice} ل.س",
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(color: mainColor),
                ),
                const SizedBox(height: 8),
                // سعر المرفقات
                Text(
                  "سعر المرفقات: ${bloc.attachmentsTotal} ل.س",
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(color: mainColor),
                ),
                const Divider(),
                // السعر النهائي
                Text(
                  "المبلغ الإجمالي: ${bloc.finalPrice} ل.س",
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(color: mainColor),
                ),
                const SizedBox(height: 8),
                const Text("يمكنك متابعة حالة الحجز من ملفك الشخصي ضمن قسم \"الحجوزات\"."),
              ],
            ),
            actions: [
            state is AddReservationLoadingState? CircularProgressIndicator(color: mainColor,) :ButtomComponent(text: "طلب حجز", onPressed: () {
            List<Map<String,dynamic>> attachment=bloc.getListAttachmentForApi();
            if(HeaderConstant.token!="") {
              bloc.add(AddReservationEvent(id: bloc.groupTripDetailesModel!.id!, totalCost: bloc.finalPrice, numberOfPeople: bloc.numberOfPeople, attachment: attachment));
            }else{
              navigatTo(context: context, page: LoginScreen());
            }

          },)

            ],
          );
        },
      ),
    );
  }
}
