import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/app_localizations.dart';
import 'package:travel_app/core/constant/color.dart';

class SearchTextfild extends StatelessWidget {
  bool autofocus = false;
  bool enabled = true;
  VoidCallback? onTap;
  VoidCallback? onEditingComplete;
  void Function(String)? onChanged;

  TextEditingController? searchController ;
   SearchTextfild({super.key,required this.autofocus,required this.enabled,this.onTap,this.onEditingComplete,this.searchController,this.onChanged});

  @override
  Widget build(BuildContext context) {
    final localizer = AppLocalizations.of(context);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Card(
      color: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: TextFormField(
          decoration: InputDecoration(
            hintText: "${localizer.translate('search')}..",
            hintStyle: TextStyle(
              color: mainColor,
              fontSize: 16,
            ),
            suffixIcon: Icon(Icons.search, color: mainColor),
            border: InputBorder.none,
          ),
          autofocus:autofocus ,
          controller: searchController,
          enabled: enabled,
          onTap:onTap ,
          onChanged:onChanged ,
          onEditingComplete:onEditingComplete ,
        ),
      ),
    );
  }
}
