import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';
import 'package:travel_app/core/constant/screen_size.dart';
import 'package:travel_app/features/profile_page/model/profile_model.dart';

class ProfileInformatiom extends StatelessWidget {
UserProfileModel userProfileModel;
   ProfileInformatiom({
    super.key,
    required this.userProfileModel
  });

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);

    return Card(
      clipBehavior: Clip.hardEdge,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: screenHeight(context) * 0.02,
          horizontal: screenWidth(context) * 0.02,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Center(
            //   child: userProfileModel.personalPhoto!=null?
            //   CircleAvatar(
            //     radius: 50,
            //     backgroundColor: Theme.of(context).cardColor.withOpacity(0.8),
            //     backgroundImage: NetworkImage("${userProfileModel.personalPhoto}"),
            //   ):CircleAvatar(
            //     radius: 50,
            //     backgroundColor: Theme.of(context).cardColor.withOpacity(0.8),
            //     child: Icon(Icons.person, color: mainColor, size: 35),
            //   ),
            // ),
           // SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInfoRow(context, localizer.translate('name'), "${userProfileModel.firstName} "),
                SizedBox(height: 5),
                _buildInfoRow(context, localizer.translate('email'),
                    "${ userProfileModel.email}"),
                SizedBox(height: 5),
                _buildInfoRow(context, localizer.translate('phone_number'),  "${ userProfileModel.phoneNumber}"),
                SizedBox(height: 5),
                _buildInfoRow(context, localizer.translate('national_id'),  "${ userProfileModel.nationalNumber}"),
                SizedBox(height: 5),
                _buildInfoRow(context, localizer.translate('address'),  "${ userProfileModel.address}"),

              ],

            ),
            SizedBox(height: 10,),
            Text("${localizer.translate('id')}:",style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),),
            SizedBox(height: 5,),
            Container(
              height: screenHeight(context) * 0.2,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: mainColor),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  "${userProfileModel.personalPhoto}",
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: Icon(
                        Icons.broken_image,
                        color: mainColor,
                        size: 50,
                      ),
                    );
                  },
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "$title: ",
          style: Theme.of(context).textTheme.titleSmall?.copyWith(color: mainColor),
        ),
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge,
            softWrap: true,
            overflow: TextOverflow.visible,
          ),
        ),
      ],
    );
  }
}
