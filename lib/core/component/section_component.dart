import 'package:flutter/material.dart';
import 'package:travel_app/core/component/text_buttom.dart';

class SectionComponent extends StatelessWidget {
  final String title;
  final void Function()? onPressed;
  const SectionComponent({super.key, required this.title,  this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title,style: Theme.of(context).textTheme.titleSmall,),
        Spacer(),
        if(onPressed!=null)
        TextButtonComponent(text:"عرض المزيد" ,onPressed:onPressed!
          ,),
      ],
    );
  }
}
