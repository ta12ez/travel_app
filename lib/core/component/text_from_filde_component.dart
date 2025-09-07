import 'package:flutter/material.dart';
import 'package:travel_app/core/constant/color.dart';

class TextFromFildeComponent extends StatelessWidget {
  final String? hintText;
  final IconData? suffixIcon;
  final IconData? prefixIcon;
  final void Function()? suffixAction;
  final String? Function(String?)? validator;
  final  bool obscureText;
  void Function(String)? onChanged;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final int? maxLines;
   TextFromFildeComponent({super.key,this.maxLines=1,  this.hintText,this.onChanged, this.suffixIcon, this.prefixIcon, this.suffixAction, required this.controller, this.validator, this.keyboardType,  this.obscureText = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Theme.of(context).cardColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: TextFormField(
          controller:controller ,
          cursorColor: mainColor,
          validator: validator,
          obscureText:obscureText,
          keyboardType:keyboardType ,
          onChanged: onChanged,
          style: TextStyle(color: mainColor),
              maxLines: maxLines,
          decoration: InputDecoration(

            fillColor: mainColor,
            focusColor: mainColor,
            suffixIcon:suffixIcon !=null?IconButton(icon: Icon(suffixIcon),onPressed: suffixAction,):null,
            hintText: hintText,
            border: InputBorder.none,
            prefixIcon: prefixIcon!=null? Icon(prefixIcon,color: mainColor):null,
          ),
        ),
      ),
    );
  }
}
