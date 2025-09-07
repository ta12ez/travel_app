import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';

class AppBarComponent extends StatelessWidget implements PreferredSizeWidget{
  final List<Widget>? actions;
  const AppBarComponent({super.key,this.actions});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: AppBar(
        title:Image.asset( isDark ? "assets/images/rehla_dark.png" : "assets/images/rehla.png",width: isDark ?75:100,height: 50,fit: BoxFit.fitWidth,),
        automaticallyImplyLeading: false,
        actions: actions,
        iconTheme: const IconThemeData(color: mainColor),
      ),
    );
  }
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
