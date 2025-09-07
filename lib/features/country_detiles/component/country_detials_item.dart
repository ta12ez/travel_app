// import 'package:flutter/material.dart';
// import 'package:travel_app/core/constant/color.dart';
// import 'package:travel_app/core/constant/screen_size.dart';
// import 'package:travel_app/features/trip_detiles/trip_detils.dart';
//
// class CountryDetialsItem extends StatelessWidget {
//   final Widget destinationPage;
//   final String image;
//   final String title;
//   const CountryDetialsItem({super.key, required this.destinationPage, required this.image, required this.title});
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: (){
//         Navigator.push(context, MaterialPageRoute(builder: (context)=>destinationPage));
//       },
//       child: Container(
//         width: screenWidth(context)*0.4,
//         child: Card(
//           clipBehavior: Clip.hardEdge,
//           // shape: RoundedRectangleBorder(
//           //   borderRadius: BorderRadius.circular(16),
//           // ),
//           child: Stack(
//             children: [
//               Positioned.fill(
//                 child: Image.asset(
//                   image,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               Positioned.fill(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.bottomCenter,
//                       end: Alignment.topCenter,
//                       colors: [
//                         Colors.black.withOpacity(0.5),
//                         Colors.transparent,
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               // اسم المحافظة
//               Positioned(
//                 bottom: 8,
//                 right: 8,
//                 child: Text(
//                   title,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                 ),
//               ),
//               // أيقونة المفضلة
//               Positioned(
//                 top: 0,
//                 left: 0,
//                 child: IconButton(
//                   constraints: BoxConstraints(),
//                   padding: EdgeInsets.zero,
//                   icon: Icon(
//                     Icons.favorite,
//                     color: whitColor,
//                     size: 20,
//                   ),
//                   onPressed: (){},
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
