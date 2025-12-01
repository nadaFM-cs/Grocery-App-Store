import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController txtController;
  final String title;
  final String hintTxt;
  final bool obscureText;
  final TextInputType? keyboardType;

  
  const MyTextField({super.key, required this.txtController, required this.title, required this.hintTxt, required this.obscureText, required this.keyboardType,});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children:
      [
        Text(
          title,
          style: TextStyle(
            color: Colors.grey[700],
            fontWeight: FontWeight.w600,
            fontSize: 16
          ),
        ),


        TextField(
          controller: txtController,
          keyboardType: keyboardType,
          obscureText: obscureText,
          decoration: InputDecoration(
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            hintText: hintTxt,
            hintStyle: TextStyle(color: Colors.grey,fontSize: 17)
          ),
        ),


        Container(
          width: double.maxFinite,
          height: 1,
          color: Color(0xffE2E2E2),
        )
      ],
    );
  }
}
