import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/features/trip_detiles/controller/add_bock_bloc.dart';

class DialogComponent extends StatelessWidget {
  int totalPrice =0;
  int pricePerPerson;
   DialogComponent({super.key,required this.pricePerPerson});

  @override
  Widget build(BuildContext context) {
    totalPrice=pricePerPerson;
    return BlocProvider<AddBockBloc>(
      
  create: (context) => AddBockBloc(),
  child: BlocConsumer<AddBockBloc, AddBockState>(
  listener: (context, state) {
  },
  builder: (context, state) {
    var bloc = BlocProvider.of<AddBockBloc>(context);
  print(bloc.numberOfPeople);
    return AlertDialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    title: const Text("إكمال الحجز"),
    content: Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    const Text("كم عدد الأشخاص؟"),
    const SizedBox(height: 10),
    Row(
    children: [
    IconButton(
    icon: Icon(Icons.remove_circle_outline,color:bloc.numberOfPeople> 1? mainColor:Colors.grey,size: 30),
    onPressed: bloc.numberOfPeople > 1
    ? () {
      int num =bloc.numberOfPeople-1;
      totalPrice=pricePerPerson*num;

      bloc.add(ChangePeopleNumberEvent(numberOfPeople:num ));
    }
    : null,
    ),
    SizedBox(width: 10,),
    Text("${bloc.numberOfPeople}", style: const TextStyle(fontSize: 25)),
    SizedBox(width: 10,),
    IconButton(
    icon: const Icon(Icons.add_circle_outline,color: mainColor,size: 30,),
    onPressed: () {
      int num =bloc.numberOfPeople+1;
      totalPrice=pricePerPerson*num;
      bloc.add(ChangePeopleNumberEvent(numberOfPeople:num ));
      print(num);

    },
    ),
    ],
    ),
    const SizedBox(height: 16),
    Text(" المبلغ الإجمالي: $totalPrice ل.س", style: const TextStyle(fontWeight: FontWeight.bold)),
    const SizedBox(height: 10),
    const Text("لإكمال الحجز، يرجى تحويل المبلغ إلى الحساب 000000000."),
    const SizedBox(height: 8),
    const Text("يمكنك متابعة حالة الحجز من ملفك الشخصي ضمن قسم \"الحجوزات\"."),
    ],
    ),
actions: [
ElevatedButton(
onPressed: () {
Navigator.of(context).pop();
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text("تم تسجيل الحجز لـ ${bloc.numberOfPeople} شخص. المبلغ: $totalPrice ل.س"),
backgroundColor: mainColor,
),
);
},
style: ElevatedButton.styleFrom(backgroundColor: mainColor),
child: const Text("تأكيد الحجز", style: TextStyle(color: Colors.white)),
),
],
);
  },
),
);
  }
}
