import 'package:flutter/material.dart';

class Product extends StatelessWidget {
  final Map obj;
  final VoidCallback onPressed;
  final VoidCallback onCart;
  
  const Product({super.key, required this.obj, required this.onPressed, required this.onCart});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: 180,

        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey,width: 1),
          borderRadius: BorderRadius.circular(15)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(obj['icon'],width: 100,height: 80,fit: BoxFit.contain,),
              ],
            ),


        Text(
          obj['name'],
          style: TextStyle(
              color: Colors.grey[800],
              fontSize: 16,
              fontWeight: FontWeight.w700
          ),
        ),

            SizedBox(height: 2,),
            Text(
              '${obj ['quantity']}${obj ['unit']}',
              style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                  fontWeight: FontWeight.w500
              ),
            ),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  obj['price'],
                  style: TextStyle(
                      color: Colors.grey[900],
                      fontSize: 18,
                      fontWeight: FontWeight.w600
                  ),
                ),

                InkWell(
                  onTap: onCart,
                    child: Container(
                        width: 40,
                        height: 40,

                        decoration: BoxDecoration(
                            color: Colors.grey[800],
                            border: Border.all(color: Colors.grey,width: 1),
                            borderRadius: BorderRadius.circular(15)
                        ),)
                  ,
                )
              ],
            )



          ],


        ),
      ),
    );
  }
}
