// bottomNavigationBar: Container(
//   decoration: BoxDecoration(
//     color: Colors.white,
//     boxShadow: [
//       BoxShadow(
//         blurRadius: 20,
//         color: Colors.black.withOpacity(.1),
//       )
//     ],
//   ),
//   child: SafeArea(
//     child: Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
//       child: GNav(
//         onTabChange: (index){
//           bloc.add(ChangeNaveBarEvent(page: index));
//         },
//         rippleColor: Colors.grey[300]!,
//         hoverColor: Colors.grey[100]!,
//         gap: 8,
//         iconSize: 24,
//         padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
//         duration: const Duration(milliseconds: 400),
//         color: activeColor,
//         activeColor: activeColor,
//         tabBackgroundColor: activeColor.withOpacity(0.1),
//         tabs: const [
//           GButton(
//             icon: Icons.home,
//             text: 'الرئيسية',
//           ),
//           GButton(
//             icon: Icons.favorite_border_outlined,
//             text: 'المفضلة',
//           ),
//           GButton(
//             icon: Icons.calendar_month,
//             text: 'تحديات',
//           ),
//           GButton(
//             icon: Icons.group_add_outlined,
//             text: 'جماعية',
//           ),
//         ],
//       ),
//     ),
//   ),
// ),