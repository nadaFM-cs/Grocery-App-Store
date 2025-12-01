import 'package:flutter/material.dart';

class SectionsOfOffers extends StatelessWidget {

  final String title;
  final bool showAllBtn;
  final VoidCallback onPressed;
  final EdgeInsets? padding;

  const SectionsOfOffers({super.key, required this.title, required this.showAllBtn, required this.onPressed, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.w600
            ),
          ),

          TextButton(onPressed: onPressed, child: Text(
            'See All',
            style: TextStyle(
                fontSize: 16,
                color: Color.fromRGBO(83, 177, 117, 1),
                fontWeight: FontWeight.w600
            ),
          ),)
        ],
      ),
    );
  }
}
