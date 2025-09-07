// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:travel_app/core/constant/color.dart';
// import 'package:travel_app/features/country_detiles/component/filter_commponent.dart';
// import 'package:travel_app/features/country_detiles/component/trip_item.dart';
// import 'package:travel_app/features/country_detiles/component/trip_list.dart';
// import 'package:travel_app/features/trip_detiles/trip_detils.dart';
//
// import 'controller/show_more_trip_bloc.dart';
// import 'model/show_more_trip_model.dart';
//
// class ShowMoreTrip extends StatelessWidget {
//   const ShowMoreTrip({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) =>
//       ShowMoreTripBloc()
//         ..add(FetchTripsEvent()),
//       child: Builder(
//           builder: (context) {
//             final theme = Theme
//                 .of(context)
//                 .textTheme;
//
//             return Directionality(
//               textDirection: TextDirection.rtl,
//
//               child: Scaffold(
//                 appBar: AppBar(
//                   title: Text("الرحلات",
//                       style: theme.titleSmall?.copyWith(color: mainColor)),
//
//                   iconTheme: const IconThemeData(color: mainColor),
//                 ),
//                 body: Padding(
//                   padding: const EdgeInsets.all(10),
//                   child: Column(
//                     children: [
//                       FilterCommponent(),
//                       const SizedBox(height: 10),
//                       TripList(),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           }
//       ),
//     );
//   }
// }