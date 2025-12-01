import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  const MyButton({super.key,required this.title,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      height: 60,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15)),
      minWidth: double.maxFinite,
      elevation: 0.1,
      color: Color.fromRGBO(83, 177, 117, 1),
      child:
    Text(title,
      style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500
      ),
    ),);
  }
}
