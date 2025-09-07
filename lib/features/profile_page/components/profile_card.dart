import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';

class ProfileCard extends StatelessWidget {
  final String title;
  final IconData icon;final void Function()?  onTap;
  final Color iconColor;
  const ProfileCard({super.key, required this.title, required this.icon, this.onTap,  this.iconColor = mainColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: InkWell(
        onTap:onTap ,
        child: Card(
          clipBehavior: Clip.hardEdge,
          child: Padding(
            padding:  EdgeInsets.symmetric(vertical:  screenHeight(context)*0.02,horizontal: screenWidth(context)*0.02),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Theme.of(context).cardColor.withOpacity(0.8),

                  child: Icon(icon,color: iconColor,size: 25,),
                ),
                SizedBox(width: 5,),
                Text(title,style: Theme.of(context).textTheme.bodyMedium,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
