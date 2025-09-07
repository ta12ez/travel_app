// import 'package:flutter/material.dart';
// import 'package:travel_app/core/constant/screen_size.dart';
// import 'package:travel_app/features/country_detiles/component/country_detials_item.dart';
// import 'package:travel_app/features/trip_detiles/trip_detils.dart';
//
// class CountryDetialsList extends StatelessWidget {
//   const CountryDetialsList({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: screenHeight(context)*0.17,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         itemCount: 10,
//         separatorBuilder: (context, index) => SizedBox(width: 5),
//         itemBuilder: (context, index) {
//           return CountryDetialsItem(destinationPage: TripDetails(id: 1,), image: "assets/images/test3.jpg", title: "مسجد أموي");
//         },
//       ),
//     );
//   }
// }
